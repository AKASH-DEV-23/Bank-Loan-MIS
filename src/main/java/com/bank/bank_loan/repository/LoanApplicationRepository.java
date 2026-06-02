package com.bank.bank_loan.repository;

import com.bank.bank_loan.entity.ApprovalStatus;
import com.bank.bank_loan.entity.LoanApplication;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.math.BigDecimal;
import java.util.List;

public interface LoanApplicationRepository extends JpaRepository<LoanApplication, Integer> {

    List<LoanApplication> findByCustomer_CustomerId(Integer customerId);

    List<LoanApplication> findByApprovalStatus(ApprovalStatus status);

    long countByApprovalStatus(ApprovalStatus status);

    @Query("""
        SELECT COALESCE(SUM(la.loanAmount), 0)
        FROM LoanApplication la
        WHERE la.approvalStatus = :status
    """)
    BigDecimal sumLoanAmountByApprovalStatus(@Param("status") ApprovalStatus status);

    @Query("""
        SELECT la FROM LoanApplication la
        WHERE
        (
            :keyword IS NULL OR :keyword = '' OR
            LOWER(la.customer.name) LIKE LOWER(CONCAT('%', :keyword, '%')) OR
            LOWER(la.customer.email) LIKE LOWER(CONCAT('%', :keyword, '%')) OR
            LOWER(la.loanProduct.productName) LIKE LOWER(CONCAT('%', :keyword, '%'))
        )
        AND
        (
            :status IS NULL OR la.approvalStatus = :status
        )
    """)
    Page<LoanApplication> searchApplications(@Param("keyword") String keyword,
                                             @Param("status") ApprovalStatus status,
                                             Pageable pageable);
}