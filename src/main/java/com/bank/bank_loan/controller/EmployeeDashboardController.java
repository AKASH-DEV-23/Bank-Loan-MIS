package com.bank.bank_loan.controller;

import com.bank.bank_loan.entity.ApprovalStatus;
import com.bank.bank_loan.entity.LoanApplication;
import com.bank.bank_loan.service.CustomerService;
import com.bank.bank_loan.service.LoanApplicationService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import java.util.List;

@Controller
@RequestMapping("/employee")
@PreAuthorize("hasRole('EMPLOYEE')")
public class EmployeeDashboardController {

    @Autowired
    private CustomerService customerService;

    @Autowired
    private LoanApplicationService loanApplicationService;

    @GetMapping("/dashboard")
    public String dashboard(Model model) {

        List<LoanApplication> allApplications = loanApplicationService.getAllApplications();
        List<LoanApplication> pendingApplicationList =
                loanApplicationService.getApplicationsByStatus(ApprovalStatus.PENDING);
        List<LoanApplication> approvedApplicationList =
                loanApplicationService.getApplicationsByStatus(ApprovalStatus.APPROVED);

        model.addAttribute("totalCustomers", customerService.getAllCustomers().size());
        model.addAttribute("totalApplications", allApplications.size());
        model.addAttribute("pendingApplications", pendingApplicationList.size());
        model.addAttribute("approvedApplications", approvedApplicationList.size());

        // Used by the Pending Applications table
        model.addAttribute("recentApplications", pendingApplicationList);

        return "employee/dashboard";
    }
}