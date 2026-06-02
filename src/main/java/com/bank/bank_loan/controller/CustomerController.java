package com.bank.bank_loan.controller;

import com.bank.bank_loan.entity.Customer;
import com.bank.bank_loan.entity.KycStatus;
import com.bank.bank_loan.service.CustomerService;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/customers")
public class CustomerController {

    @Autowired
    private CustomerService customerService;

    // List all customers
    @GetMapping
    public String listCustomers(@RequestParam(defaultValue = "0") int page,
                                @RequestParam(defaultValue = "10") int size,
                                @RequestParam(required = false) String keyword,
                                @RequestParam(required = false) String kycStatus,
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

        com.bank.bank_loan.entity.KycStatus selectedKycStatus = null;

        if (kycStatus != null && !kycStatus.trim().isEmpty()) {
            try {
                selectedKycStatus = com.bank.bank_loan.entity.KycStatus.valueOf(kycStatus.trim());
            } catch (IllegalArgumentException ex) {
                selectedKycStatus = null;
            }
        }

        var pageable = org.springframework.data.domain.PageRequest.of(
                page,
                size,
                org.springframework.data.domain.Sort.by("customerId").descending()
        );

        var customerPage = customerService.getCustomersPage(keyword, selectedKycStatus, pageable);

        model.addAttribute("customerPage", customerPage);
        model.addAttribute("customers", customerPage.getContent());

        model.addAttribute("currentPage", page);
        model.addAttribute("pageSize", size);
        model.addAttribute("keyword", keyword == null ? "" : keyword);
        model.addAttribute("kycStatus", kycStatus == null ? "" : kycStatus);

        model.addAttribute("totalCustomers", customerPage.getTotalElements());
        model.addAttribute("totalPages", customerPage.getTotalPages());

        model.addAttribute("allCustomersCount", customerService.countCustomers());

        try {
            model.addAttribute("verifiedCustomersCount",
                    customerService.countCustomersByKycStatus(com.bank.bank_loan.entity.KycStatus.VERIFIED));
        } catch (Exception ex) {
            model.addAttribute("verifiedCustomersCount", 0);
        }

        try {
            model.addAttribute("pendingCustomersCount",
                    customerService.countCustomersByKycStatus(com.bank.bank_loan.entity.KycStatus.PENDING));
        } catch (Exception ex) {
            model.addAttribute("pendingCustomersCount", 0);
        }

        return "customer/list";
    }

    // Show register form
    @GetMapping("/register")
    public String showRegisterForm(Model model) {
        model.addAttribute("customer", new Customer());
        model.addAttribute("kycStatuses", KycStatus.values());
        return "customer/form";
    }

    // Register customer
    @PostMapping("/register")
    public String registerCustomer(@Valid @ModelAttribute("customer") Customer customer,
                                   BindingResult result, Model model,
                                   RedirectAttributes ra) {
        if (result.hasErrors()) {
            model.addAttribute("kycStatuses", KycStatus.values());
            return "customer/form";
        }
        customerService.saveCustomer(customer);
        ra.addFlashAttribute("success", "Customer registered successfully!");
        return "redirect:/customers";
    }

    // Show customer details
    @GetMapping("/{id}")
    public String getCustomerDetails(@PathVariable Integer id, Model model) {
        Customer customer = customerService.getCustomerById(id)
                .orElseThrow(() -> new RuntimeException("Customer not found: " + id));
        model.addAttribute("customer", customer);
        return "customer/details";
    }

    // Show edit form
    @GetMapping("/{id}/edit")
    public String showEditForm(@PathVariable Integer id, Model model) {
        Customer customer = customerService.getCustomerById(id)
                .orElseThrow(() -> new RuntimeException("Customer not found: " + id));
        model.addAttribute("customer", customer);
        model.addAttribute("kycStatuses", KycStatus.values());
        return "customer/form";
    }

    // Update customer
    @PostMapping("/{id}/edit")
    public String updateCustomerProfile(@PathVariable Integer id,
                                        @Valid @ModelAttribute("customer") Customer customer,
                                        BindingResult result, Model model,
                                        RedirectAttributes ra) {
        if (result.hasErrors()) {
            model.addAttribute("kycStatuses", KycStatus.values());
            return "customer/form";
        }
        customerService.updateCustomer(id, customer);
        ra.addFlashAttribute("success", "Customer profile updated successfully!");
        return "redirect:/customers/" + id;
    }

    // Delete customer
    @PostMapping("/{id}/delete")
    public String deleteCustomer(@PathVariable Integer id, RedirectAttributes ra) {
        customerService.deleteCustomer(id);
        ra.addFlashAttribute("success", "Customer deleted successfully!");
        return "redirect:/customers";
    }
}
