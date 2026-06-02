package com.bank.bank_loan.controller;

import com.bank.bank_loan.entity.ApprovalStatus;
import com.bank.bank_loan.entity.LoanApplication;
import com.bank.bank_loan.service.CustomerService;
import com.bank.bank_loan.service.LoanApplicationService;
import com.bank.bank_loan.service.LoanProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.math.BigDecimal;

@Controller
@RequestMapping("/loan-applications")
public class LoanApplicationController {

    @Autowired
    private LoanApplicationService loanApplicationService;

    @Autowired
    private CustomerService customerService;

    @Autowired
    private LoanProductService loanProductService;


    @GetMapping
    public String listApplications(@RequestParam(defaultValue = "0") int page,
                                   @RequestParam(defaultValue = "10") int size,
                                   @RequestParam(required = false) String keyword,
                                   @RequestParam(required = false) String status,
                                   Model model) {

        if (page < 0) {
            page = 0;
        }

        if (size <= 0) {
            size = 10;
        }

        if (size > 50) {
            size = 50;
        }

        ApprovalStatus selectedStatus = null;

        if (status != null && !status.trim().isEmpty()) {
            try {
                selectedStatus = ApprovalStatus.valueOf(status.trim());
            } catch (IllegalArgumentException ex) {
                selectedStatus = null;
            }
        }
        var pageable = org.springframework.data.domain.PageRequest.of(
                page,
                size,
                org.springframework.data.domain.Sort.by("applicationId").descending()
        );

        var applicationPage = loanApplicationService.getApplicationsPage(keyword, selectedStatus, pageable);

        model.addAttribute("applicationPage", applicationPage);
        model.addAttribute("applications", applicationPage.getContent());

        model.addAttribute("currentPage", page);
        model.addAttribute("pageSize", size);
        model.addAttribute("keyword", keyword == null ? "" : keyword);
        model.addAttribute("status", status == null ? "" : status);

        model.addAttribute("totalApplications", applicationPage.getTotalElements());
        model.addAttribute("totalPages", applicationPage.getTotalPages());

        model.addAttribute("allApplicationsCount", loanApplicationService.countApplications());
        model.addAttribute("pendingApplicationsCount", loanApplicationService.countByStatus(ApprovalStatus.PENDING));
        model.addAttribute("approvedApplicationsCount", loanApplicationService.countByStatus(ApprovalStatus.APPROVED));
        model.addAttribute("rejectedApplicationsCount", loanApplicationService.countByStatus(ApprovalStatus.REJECTED));

        return "loanapplication/list";
    }


    @GetMapping("/apply")
    public String showApplyForm(Model model) {
        model.addAttribute("customers", customerService.getAllCustomers());
        model.addAttribute("loanProducts", loanProductService.getAllLoanProducts());
        return "loanapplication/form";
    }

    @PostMapping("/apply")
    public String applyForLoan(@RequestParam Integer customerId,
                               @RequestParam Integer loanProductId,
                               @RequestParam BigDecimal loanAmount,
                               RedirectAttributes ra) {
        try {
            LoanApplication app = loanApplicationService.applyForLoan(customerId, loanProductId, loanAmount);
            ra.addFlashAttribute("success", "Loan application submitted successfully! Application ID: " + app.getApplicationId());
        } catch (Exception e) {
            ra.addFlashAttribute("error", "Error submitting application: " + e.getMessage());
        }
        return "redirect:/loan-applications";
    }

    @GetMapping("/{id}/status")
    public String getApplicationStatus(@PathVariable Integer id, Model model) {
        LoanApplication application = loanApplicationService.getApplicationById(id);

        model.addAttribute("application", application);
        model.addAttribute("statuses", ApprovalStatus.values());

        return "loanapplication/status";
    }

    @PostMapping("/{id}/process")
    public String processLoanApplication(@PathVariable Integer id,
                                         @RequestParam ApprovalStatus approvalStatus,
                                         RedirectAttributes ra) {
        try {
            loanApplicationService.processApplication(id, approvalStatus);
            ra.addFlashAttribute("success", "Application " + id + " has been " + approvalStatus.name().toLowerCase() + ".");
        } catch (Exception e) {
            ra.addFlashAttribute("error", "Error: " + e.getMessage());
        }
        return "redirect:/loan-applications";
    }
}
