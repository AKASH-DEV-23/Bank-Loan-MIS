package com.bank.bank_loan.controller;

import com.bank.bank_loan.entity.Customer;
import com.bank.bank_loan.entity.User;
import com.bank.bank_loan.service.CustomerService;
import com.bank.bank_loan.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
public class AuthController {

    @Autowired
    private UserService userService;

    @Autowired
    private CustomerService customerService;

    @GetMapping("/login")
    public String loginPage() {
        return "login";
    }

    @GetMapping("/signup")
    public String signupPage() {
        return "signup";
    }

    @PostMapping("/register")
    public String registerUser(
            @RequestParam String username,
            @RequestParam String email,
            @RequestParam String fullName,
            @RequestParam String phone,
            @RequestParam String password,
            @RequestParam String confirmPassword,
            Model model,
            RedirectAttributes redirectAttributes) {

        // Validation
        if (!password.equals(confirmPassword)) {
            model.addAttribute("error", "Passwords do not match");
            return "signup";
        }

        if (userService.usernameExists(username)) {
            model.addAttribute("error", "Username already exists");
            return "signup";
        }

        if (password.length() < 8) {
            model.addAttribute("error", "Password must be at least 6 characters");
            return "signup";
        }

        try {
            // Create new customer
            Customer customer = new Customer();
            customer.setName(fullName);
            customer.setEmail(email);
            customer.setPhone(phone);
            customer = customerService.saveCustomer(customer);

            // Create user with CUSTOMER role
            User user = new User();
            user.setUsername(username);
            user.setEmail(email);
            user.setFullName(fullName);
            user.setPassword(password);
            user.setCustomer(customer);
            userService.createCustomerUser(user, customer);

            redirectAttributes.addFlashAttribute("successMessage", "Registration successful! Please login.");
            return "redirect:/login";
        } catch (Exception e) {
            model.addAttribute("error", "Registration failed: " + e.getMessage());
            return "signup";
        }
    }

    @GetMapping("/access-denied")
    public String accessDenied() {
        return "access-denied";
    }
}
