package com.bank.bank_loan.entity;

import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.math.BigDecimal;
import java.time.LocalDate;

@Entity
@Table(name = "LoanApplication")
@NoArgsConstructor
@AllArgsConstructor
@Setter
@Getter
public class LoanApplication {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer applicationId;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "customerId", nullable = false)
    private Customer customer;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "loanProductId", nullable = false)
    private LoanProduct loanProduct;

    @NotNull(message = "Loan amount is required")
    @DecimalMin(value = "0.01", message = "Loan amount must be positive")
    @Column(nullable = false, precision = 10, scale = 2)
    private BigDecimal loanAmount;

    @NotNull(message = "Application date is required")
    @Column(nullable = false)
    private LocalDate applicationDate;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private ApprovalStatus approvalStatus = ApprovalStatus.PENDING;

    @PrePersist
    public void prePersist() {
        if (applicationDate == null) {
            applicationDate = LocalDate.now();
        }

        if (approvalStatus == null) {
            approvalStatus = ApprovalStatus.PENDING;
        }
    }
}