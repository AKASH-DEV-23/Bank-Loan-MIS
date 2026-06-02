package com.bank.bank_loan.controller;

import com.bank.bank_loan.entity.PaymentStatus;
import com.bank.bank_loan.service.ReportService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import com.bank.bank_loan.entity.ApprovalStatus;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
@RequestMapping("/reports")
public class ReportController {

    @Autowired
    private ReportService reportService;

    @GetMapping("/loans")
    public String generateLoanReport(@RequestParam(defaultValue = "0") int page,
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

        model.addAllAttributes(reportService.getLoanReport(keyword, selectedStatus, pageable));

        model.addAttribute("currentPage", page);
        model.addAttribute("pageSize", size);
        model.addAttribute("keyword", keyword == null ? "" : keyword);
        model.addAttribute("status", status == null ? "" : status);

        return "report/loanReport";
    }

    @GetMapping("/repayments")
    public String generateRepaymentReport(@RequestParam(defaultValue = "0") int page,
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

        PaymentStatus selectedStatus = null;

        if (status != null && !status.trim().isEmpty()) {
            try {
                selectedStatus = PaymentStatus.valueOf(status.trim());
            } catch (IllegalArgumentException ex) {
                selectedStatus = null;
            }
        }

        var pageable = org.springframework.data.domain.PageRequest.of(
                page,
                size,
                org.springframework.data.domain.Sort.by("repaymentId").descending()
        );

        model.addAllAttributes(reportService.getRepaymentReport(keyword, selectedStatus, pageable));

        model.addAttribute("currentPage", page);
        model.addAttribute("pageSize", size);
        model.addAttribute("keyword", keyword == null ? "" : keyword);
        model.addAttribute("status", status == null ? "" : status);

        return "report/repaymentReport";
    }

    @GetMapping("/outstanding-loans")
    public String generateOutstandingLoansReport(@RequestParam(defaultValue = "0") int page,
                                                 @RequestParam(defaultValue = "10") int size,
                                                 @RequestParam(required = false) String keyword,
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

        var pageable = org.springframework.data.domain.PageRequest.of(
                page,
                size,
                org.springframework.data.domain.Sort.by("applicationId").descending()
        );

        model.addAllAttributes(reportService.getOutstandingLoansReport(keyword, pageable));

        model.addAttribute("currentPage", page);
        model.addAttribute("pageSize", size);
        model.addAttribute("keyword", keyword == null ? "" : keyword);

        return "report/outstandingLoans";
    }
}
