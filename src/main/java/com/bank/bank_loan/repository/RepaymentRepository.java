package com.bank.bank_loan.repository;

import com.bank.bank_loan.entity.PaymentStatus;
import com.bank.bank_loan.entity.Repayment;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.math.BigDecimal;
import java.util.List;

public interface RepaymentRepository extends JpaRepository<Repayment, Integer> {

    List<Repayment> findByLoanApplication_ApplicationId(Integer applicationId);

    List<Repayment> findByPaymentStatus(PaymentStatus status);

    long countByPaymentStatus(PaymentStatus status);

    @Query("SELECT COALESCE(SUM(r.amountDue), 0) FROM Repayment r " +
            "WHERE r.paymentStatus = :status")
    BigDecimal sumAmountDueByPaymentStatus(@Param("status") PaymentStatus status);

    @Query("SELECT COALESCE(SUM(r.amountDue), 0) FROM Repayment r " +
            "WHERE r.loanApplication.applicationId = :applicationId " +
            "AND r.paymentStatus = 'PENDING'")
    BigDecimal findOutstandingBalance(@Param("applicationId") Integer applicationId);

    @Query("""
        SELECT r FROM Repayment r
        WHERE
        (
            :keyword IS NULL OR :keyword = '' OR
            LOWER(r.loanApplication.customer.name) LIKE LOWER(CONCAT('%', :keyword, '%')) OR
            LOWER(r.loanApplication.customer.email) LIKE LOWER(CONCAT('%', :keyword, '%')) OR
            STR(r.loanApplication.applicationId) LIKE CONCAT('%', :keyword, '%')
        )
        AND
        (
            :status IS NULL OR r.paymentStatus = :status
        )
    """)
    Page<Repayment> searchRepayments(@Param("keyword") String keyword,
                                     @Param("status") PaymentStatus status,
                                     Pageable pageable);
}