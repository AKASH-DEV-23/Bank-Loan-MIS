package com.bank.bank_loan.controller;

import com.bank.bank_loan.entity.Customer;
import com.bank.bank_loan.entity.LoanApplication;
import com.bank.bank_loan.entity.LoanProduct;
import com.bank.bank_loan.entity.Repayment;
import com.bank.bank_loan.entity.User;
import com.bank.bank_loan.service.CustomerService;
import com.bank.bank_loan.service.LoanApplicationService;
import com.bank.bank_loan.service.LoanProductService;
import com.bank.bank_loan.service.RepaymentService;
import com.bank.bank_loan.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.math.BigDecimal;
import java.util.List;

@Controller
@RequestMapping("/my-loans")
@PreAuthorize("hasRole('CUSTOMER')")
public class CustomerPortalController {

    @Autowired
    private UserService userService;

    @Autowired
    private CustomerService customerService;

    @Autowired
    private LoanApplicationService loanApplicationService;

    @Autowired
    private LoanProductService loanProductService;

    @Autowired
    private RepaymentService repaymentService;

    private User getLoggedUser(Authentication auth) {
        return userService.getUserByUsername(auth.getName())
                .orElseThrow(() -> new RuntimeException("Logged-in user not found"));
    }

    private Customer getLoggedCustomer(Authentication auth) {
        User user = getLoggedUser(auth);

        if (user.getCustomer() == null) {
            throw new RuntimeException("No customer profile linked with this user account");
        }

        return user.getCustomer();
    }

    @GetMapping("/dashboard")
    public String dashboard(Authentication auth, Model model) {
        Customer customer = getLoggedCustomer(auth);

        List<LoanApplication> applications =
                loanApplicationService.getApplicationsByCustomer(customer);

        long activeLoans = applications.stream()
                .filter(app -> "APPROVED".equalsIgnoreCase(String.valueOf(app.getApprovalStatus())))
                .count();

        long pendingLoans = applications.stream()
                .filter(app -> "PENDING".equalsIgnoreCase(String.valueOf(app.getApprovalStatus())))
                .count();

        long rejectedLoans = applications.stream()
                .filter(app -> "REJECTED".equalsIgnoreCase(String.valueOf(app.getApprovalStatus())))
                .count();

        List<LoanApplication> recentApplications = applications.stream()
                .limit(5)
                .toList();

        model.addAttribute("customer", customer);
        model.addAttribute("applications", applications);
        model.addAttribute("recentApplications", recentApplications);
        model.addAttribute("totalApplications", applications.size());
        model.addAttribute("activeLoans", activeLoans);
        model.addAttribute("pendingLoans", pendingLoans);
        model.addAttribute("rejectedLoans", rejectedLoans);
        model.addAttribute("outstandingBalance",
                repaymentService.getOutstandingBalanceForCustomer(customer));

        return "customer/dashboard";
    }

    @GetMapping("/applications")
    public String myApplications(Authentication auth, Model model) {
        Customer customer = getLoggedCustomer(auth);

        List<LoanApplication> applications =
                loanApplicationService.getApplicationsByCustomer(customer);

        long approvedCount = applications.stream()
                .filter(app -> "APPROVED".equalsIgnoreCase(String.valueOf(app.getApprovalStatus())))
                .count();

        long pendingCount = applications.stream()
                .filter(app -> "PENDING".equalsIgnoreCase(String.valueOf(app.getApprovalStatus())))
                .count();

        long rejectedCount = applications.stream()
                .filter(app -> "REJECTED".equalsIgnoreCase(String.valueOf(app.getApprovalStatus())))
                .count();

        model.addAttribute("applications", applications);
        model.addAttribute("totalApplications", applications.size());
        model.addAttribute("approvedCount", approvedCount);
        model.addAttribute("pendingCount", pendingCount);
        model.addAttribute("rejectedCount", rejectedCount);

        return "customer/my-applications";
    }

    @GetMapping("/apply")
    public String applyForm(
            Authentication auth,
            Model model,
            @RequestParam(defaultValue = "") String keyword,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "6") int size
    ) {
        Customer customer = getLoggedCustomer(auth);

        model.addAttribute("customer", customer);

        Page<LoanProduct> loanProductPage =
                loanProductService.searchLoanProducts(keyword, page, size);

        model.addAttribute("loanProductPage", loanProductPage);
        model.addAttribute("loanProducts", loanProductPage.getContent());
        model.addAttribute("keyword", keyword);
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", loanProductPage.getTotalPages());
        model.addAttribute("totalItems", loanProductPage.getTotalElements());
        model.addAttribute("pageSize", size);

        return "customer/apply";
    }

    @PostMapping("/apply")
    public String submitApplication(@RequestParam Integer loanProductId,
                                    @RequestParam BigDecimal loanAmount,
                                    Authentication auth,
                                    RedirectAttributes redirectAttributes) {

        Customer customer = getLoggedCustomer(auth);

        LoanProduct product = loanProductService.getLoanProductById(loanProductId)
                .orElseThrow(() -> new RuntimeException("Loan product not found"));

        if (loanAmount == null || loanAmount.compareTo(BigDecimal.ZERO) <= 0) {
            redirectAttributes.addFlashAttribute("error", "Please enter a valid loan amount.");
            return "redirect:/my-loans/apply";
        }

        if (product.getMinAmount() != null && loanAmount.compareTo(product.getMinAmount()) < 0) {
            redirectAttributes.addFlashAttribute("error",
                    "Loan amount cannot be less than ₹" + product.getMinAmount());
            return "redirect:/my-loans/apply";
        }

        if (product.getMaxAmount() != null && loanAmount.compareTo(product.getMaxAmount()) > 0) {
            redirectAttributes.addFlashAttribute("error",
                    "Loan amount cannot be greater than ₹" + product.getMaxAmount());
            return "redirect:/my-loans/apply";
        }

        loanApplicationService.applyForLoan(customer, product, loanAmount);

        redirectAttributes.addFlashAttribute("success",
                "Loan application submitted successfully!");

        return "redirect:/my-loans/applications";
    }

    @GetMapping("/repayments/{applicationId}")
    public String repaymentSchedule(@PathVariable Long applicationId,
                                    Authentication auth,
                                    Model model) {

        Customer customer = getLoggedCustomer(auth);

        LoanApplication application = loanApplicationService.getApplicationById(applicationId)
                .orElseThrow(() -> new RuntimeException("Application not found"));

        if (application.getCustomer() == null ||
                !application.getCustomer().getCustomerId().equals(customer.getCustomerId())) {
            return "redirect:/access-denied";
        }

        model.addAttribute("application", application);
        model.addAttribute("schedule", repaymentService.getRepaymentsByApplication(application));
        model.addAttribute("outstandingBalance",
                repaymentService.getOutstandingBalance(application));

        return "customer/repayment-schedule";
    }

    @PostMapping("/pay/{repaymentId}")
    public String makePayment(@PathVariable Long repaymentId,
                              Authentication auth,
                              RedirectAttributes redirectAttributes) {

        Customer customer = getLoggedCustomer(auth);

        Repayment repayment = repaymentService.getRepaymentById(repaymentId)
                .orElseThrow(() -> new RuntimeException("Repayment not found"));

        LoanApplication application = repayment.getLoanApplication();

        if (application == null ||
                application.getCustomer() == null ||
                !application.getCustomer().getCustomerId().equals(customer.getCustomerId())) {
            return "redirect:/access-denied";
        }

        repaymentService.makePayment(repaymentId);

        redirectAttributes.addFlashAttribute("success",
                "Payment recorded successfully!");

        return "redirect:/my-loans/repayments/" + application.getApplicationId();
    }

    @GetMapping("/profile")
    public String profile(Authentication auth, Model model) {
        User user = getLoggedUser(auth);

        model.addAttribute("user", user);
        model.addAttribute("customer", user != null ? user.getCustomer() : null);

        return "customer/profile";
    }
}