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
@Table(name = "Repayment")
@Setter
@Getter
@NoArgsConstructor
@AllArgsConstructor
public class Repayment {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer repaymentId;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "applicationId", nullable = false)
    private LoanApplication loanApplication;

    @Column(nullable = false)
    private LocalDate dueDate;

    @Column(nullable = false, precision = 10, scale = 2)
    private BigDecimal amountDue;

    private LocalDate paymentDate;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private PaymentStatus paymentStatus = PaymentStatus.PENDING;

    public Repayment(LoanApplication loanApplication, LocalDate dueDate, BigDecimal amountDue) {
        this.loanApplication=loanApplication;
        this.dueDate=dueDate;
        this.amountDue=amountDue;
    }

    public void setApplication(LoanApplication application) {
        this.loanApplication=application;
    }
}
