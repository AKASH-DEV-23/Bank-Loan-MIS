package com.bank.bank_loan.controller;

import com.bank.bank_loan.entity.LoanProduct;
import com.bank.bank_loan.service.LoanProductService;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/loan-products")
public class LoanProductController {

    @Autowired
    private LoanProductService loanProductService;

    @GetMapping
    public String listLoanProducts(@RequestParam(defaultValue = "0") int page,
                                   @RequestParam(defaultValue = "9") int size,
                                   @RequestParam(required = false) String keyword,
                                   Model model) {

        if (page < 0) {
            page = 0;
        }

        if (size <= 0) {
            size = 9;
        }

        if (size > 48) {
            size = 48;
        }

        var pageable = org.springframework.data.domain.PageRequest.of(
                page,
                size,
                org.springframework.data.domain.Sort.by("loanProductId").descending()
        );

        var productPage = loanProductService.getLoanProductsPage(keyword, pageable);

        model.addAttribute("productPage", productPage);
        model.addAttribute("products", productPage.getContent());

        model.addAttribute("currentPage", page);
        model.addAttribute("pageSize", size);
        model.addAttribute("keyword", keyword == null ? "" : keyword);

        model.addAttribute("totalProducts", productPage.getTotalElements());
        model.addAttribute("totalPages", productPage.getTotalPages());
        model.addAttribute("allProductsCount", loanProductService.countLoanProducts());

        return "loanproduct/list";
    }

    @GetMapping("/add")
    public String showAddForm(Model model) {
        model.addAttribute("product", new LoanProduct());
        return "loanproduct/form";
    }

    @PostMapping("/add")
    public String addLoanProduct(@Valid @ModelAttribute("product") LoanProduct product,
                                 BindingResult result, RedirectAttributes ra) {
        if (result.hasErrors()) {
            return "loanproduct/form";
        }
        loanProductService.saveLoanProduct(product);
        ra.addFlashAttribute("success", "Loan product added successfully!");
        return "redirect:/loan-products";
    }

    @GetMapping("/{id}")
    public String getLoanProductDetails(@PathVariable Integer id, Model model) {
        LoanProduct product = loanProductService.getLoanProductById(id)
                .orElseThrow(() -> new RuntimeException("Loan product not found: " + id));
        model.addAttribute("product", product);
        return "loanproduct/details";
    }

    @GetMapping("/{id}/edit")
    public String showEditForm(@PathVariable Integer id, Model model) {
        LoanProduct product = loanProductService.getLoanProductById(id)
                .orElseThrow(() -> new RuntimeException("Loan product not found: " + id));
        model.addAttribute("product", product);
        return "loanproduct/form";
    }

    @PostMapping("/{id}/edit")
    public String updateLoanProduct(@PathVariable Integer id,
                                    @Valid @ModelAttribute("product") LoanProduct product,
                                    BindingResult result, RedirectAttributes ra) {
        if (result.hasErrors()) {
            return "loanproduct/form";
        }
        loanProductService.updateLoanProduct(id, product);
        ra.addFlashAttribute("success", "Loan product updated successfully!");
        return "redirect:/loan-products";
    }

    @PostMapping("/{id}/delete")
    public String deleteLoanProduct(@PathVariable Integer id, RedirectAttributes ra) {
        loanProductService.deleteLoanProduct(id);
        ra.addFlashAttribute("success", "Loan product deleted successfully!");
        return "redirect:/loan-products";
    }
}
