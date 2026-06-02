package com.bank.bank_loan.controller;

import com.bank.bank_loan.entity.Role;
import com.bank.bank_loan.entity.User;
import com.bank.bank_loan.service.CustomerService;
import com.bank.bank_loan.service.LoanApplicationService;
import com.bank.bank_loan.service.ReportService;
import com.bank.bank_loan.service.UserService;
import lombok.AllArgsConstructor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@AllArgsConstructor
@RequestMapping("/admin")
@PreAuthorize("hasRole('ADMIN')")
public class AdminController {

    private UserService userService;
    private CustomerService customerService;
    private LoanApplicationService loanApplicationService;
    private ReportService reportService;

    @GetMapping("/dashboard")
    public String dashboard(Model model) {
        var stats = reportService.getDashboardStats();
        model.addAttribute("totalCustomers", stats.get("totalCustomers"));
        model.addAttribute("totalApplications", stats.get("totalApplications"));
        model.addAttribute("approvedLoans", stats.get("approvedLoans"));
        model.addAttribute("pendingLoans", stats.get("pendingLoans"));
        model.addAttribute("totalEmployees", userService.getAllEmployees().size());
        model.addAttribute("recentApplications", loanApplicationService.getAllApplications());
        return "admin/dashboard";
    }

    @GetMapping("/employees")
    public String listEmployees(@RequestParam(defaultValue = "0") int page,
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
                org.springframework.data.domain.Sort.by("userId").descending()
        );

        var employeePage = userService.getEmployeesPage(keyword, pageable);

        model.addAttribute("employeePage", employeePage);
        model.addAttribute("employees", employeePage.getContent());

        model.addAttribute("currentPage", page);
        model.addAttribute("pageSize", size);
        model.addAttribute("keyword", keyword == null ? "" : keyword);

        model.addAttribute("totalEmployees", employeePage.getTotalElements());
        model.addAttribute("totalPages", employeePage.getTotalPages());

        return "admin/employees/list";
    }

    @GetMapping("/employees/new")
    public String newEmployeeForm(Model model) {
        model.addAttribute("employee", new User());
        model.addAttribute("isEdit", false);
        return "admin/employees/form";
    }

    @PostMapping("/employees/new")
    public String createEmployee(@ModelAttribute("employee") User user, RedirectAttributes ra) {
        if (userService.usernameExists(user.getUsername())) {
            ra.addFlashAttribute("error", "Username already exists.");
            return "redirect:/admin/employees/new";
        }

        user.setRole(Role.EMPLOYEE);
        userService.createEmployee(user);

        ra.addFlashAttribute("success", "Employee created successfully.");
        return "redirect:/admin/employees";
    }

    @GetMapping("/employees/{id}/edit")
    public String editEmployeeForm(@PathVariable Integer id, Model model) {
        User user = userService.getUserById(id)
                .orElseThrow(() -> new RuntimeException("User not found"));

        model.addAttribute("employee", user);
        model.addAttribute("isEdit", true);
        return "admin/employees/form";
    }

    @PostMapping("/employees/{id}/edit")
    public String updateEmployee(@PathVariable Integer id,
                                 @ModelAttribute("employee") User user,
                                 RedirectAttributes ra) {
        userService.updateEmployee(id, user);
        ra.addFlashAttribute("success", "Employee updated successfully.");
        return "redirect:/admin/employees";
    }

    @PostMapping("/employees/{id}/toggle")
    public String toggleStatus(@PathVariable Integer id, RedirectAttributes ra) {
        userService.toggleUserStatus(id);
        ra.addFlashAttribute("success", "Employee status updated.");
        return "redirect:/admin/employees";
    }

    @PostMapping("/employees/{id}/delete")
    public String deleteEmployee(@PathVariable Integer id, RedirectAttributes ra) {
        userService.deleteUser(id);
        ra.addFlashAttribute("success", "Employee deleted.");
        return "redirect:/admin/employees";
    }
}