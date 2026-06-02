package com.bank.bank_loan.controller;

import com.bank.bank_loan.entity.LoanApplication;
import com.bank.bank_loan.entity.Repayment;
import com.bank.bank_loan.service.LoanApplicationService;
import com.bank.bank_loan.service.RepaymentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.Collections;
import java.util.List;

@Controller
@RequestMapping("/repayments")
public class RepaymentController {

    @Autowired
    private RepaymentService repaymentService;

    @Autowired
    private LoanApplicationService loanApplicationService;

    @GetMapping
    public String repaymentHome(RedirectAttributes ra) {
        ra.addFlashAttribute("error", "Please select a loan application to view repayment details.");
        return "redirect:/loan-applications";
    }

    @GetMapping("/schedule/{applicationId}")
    public String getRepaymentSchedule(
            @PathVariable Integer applicationId,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "10") int size,
            Model model) {

        LoanApplication application = loanApplicationService.getApplicationById(applicationId);

        List<Repayment> fullSchedule = repaymentService.getScheduleByApplication(applicationId);

        int totalItems = fullSchedule == null ? 0 : fullSchedule.size();
        int totalPages = (int) Math.ceil((double) totalItems / size);

        if (page < 0) {
            page = 0;
        }

        if (totalPages > 0 && page >= totalPages) {
            page = totalPages - 1;
        }

        int start = page * size;
        int end = Math.min(start + size, totalItems);

        List<Repayment> paginatedSchedule = totalItems == 0
                ? Collections.emptyList()
                : fullSchedule.subList(start, end);

        model.addAttribute("application", application);
        model.addAttribute("schedule", paginatedSchedule);
        model.addAttribute("outstandingBalance", repaymentService.getOutstandingBalance(applicationId));

        model.addAttribute("currentPage", page);
        model.addAttribute("pageSize", size);
        model.addAttribute("totalItems", totalItems);
        model.addAttribute("totalPages", totalPages);
        model.addAttribute("startItem", totalItems == 0 ? 0 : start + 1);
        model.addAttribute("endItem", end);

        return "repayment/schedule";
    }

    @PostMapping("/{repaymentId}/pay")
    public String makePayment(@PathVariable Integer repaymentId,
                              @RequestParam Integer applicationId,
                              RedirectAttributes ra) {
        try {
            repaymentService.makePayment(repaymentId);
            ra.addFlashAttribute("success", "Payment recorded successfully!");
        } catch (Exception e) {
            ra.addFlashAttribute("error", "Error processing payment: " + e.getMessage());
        }

        return "redirect:/repayments/schedule/" + applicationId;
    }

    @GetMapping("/outstanding/{applicationId}")
    public String getOutstandingBalance(@PathVariable Integer applicationId, Model model) {

        LoanApplication application = loanApplicationService.getApplicationById(applicationId);

        model.addAttribute("application", application);
        model.addAttribute("outstandingBalance", repaymentService.getOutstandingBalance(applicationId));

        return "repayment/outstanding";
    }

    @GetMapping("/outstanding")
    public String outstandingWithoutApplicationId(RedirectAttributes ra) {
        ra.addFlashAttribute("error", "Please select a loan application to view outstanding balance.");
        return "redirect:/loan-applications";
    }
}