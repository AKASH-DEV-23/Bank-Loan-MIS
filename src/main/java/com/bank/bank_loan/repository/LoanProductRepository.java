package com.bank.bank_loan.repository;

import com.bank.bank_loan.entity.LoanProduct;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface LoanProductRepository extends JpaRepository<LoanProduct, Integer> {

    List<LoanProduct> findByProductNameContainingIgnoreCase(String name);

    Page<LoanProduct> findByProductNameContainingIgnoreCase(String keyword, Pageable pageable);

    boolean existsByProductName(String productName);
}