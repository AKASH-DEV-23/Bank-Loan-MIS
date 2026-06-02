package com.bank.bank_loan.service;

import com.bank.bank_loan.entity.LoanProduct;
import com.bank.bank_loan.repository.LoanProductRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
@Transactional
public class LoanProductService {

    @Autowired
    private LoanProductRepository loanProductRepository;

    public List<LoanProduct> getAllLoanProducts() {
        return loanProductRepository.findAll();
    }

    public Optional<LoanProduct> getLoanProductById(Integer id) {
        return loanProductRepository.findById(id);
    }

    public LoanProduct saveLoanProduct(LoanProduct product) {
        return loanProductRepository.save(product);
    }

    public LoanProduct updateLoanProduct(Integer id, LoanProduct updated) {
        LoanProduct existing = loanProductRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Loan product not found with id: " + id));
        existing.setProductName(updated.getProductName());
        existing.setInterestRate(updated.getInterestRate());
        existing.setMinAmount(updated.getMinAmount());
        existing.setMaxAmount(updated.getMaxAmount());
        existing.setTenure(updated.getTenure());
        return loanProductRepository.save(existing);
    }

    public void deleteLoanProduct(Integer id) {
        loanProductRepository.deleteById(id);
    }


    public Page<LoanProduct> getLoanProductsPage(String keyword, Pageable pageable) {
        if (keyword == null || keyword.trim().isEmpty()) {
            return loanProductRepository.findAll(pageable);
        }

        return loanProductRepository.findByProductNameContainingIgnoreCase(keyword.trim(), pageable);
    }

    public long countLoanProducts() {
        return loanProductRepository.count();
    }


    public Page<LoanProduct> searchLoanProducts(String keyword, int page, int size) {
        Pageable pageable = PageRequest.of(
                page,
                size,
                Sort.by("productName").ascending()
        );

        if (keyword != null && !keyword.trim().isEmpty()) {
            return loanProductRepository.findByProductNameContainingIgnoreCase(keyword.trim(), pageable);
        }

        return loanProductRepository.findAll(pageable);
    }


}
