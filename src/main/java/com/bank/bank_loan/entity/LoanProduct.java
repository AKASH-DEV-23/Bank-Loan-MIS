package com.bank.bank_loan.entity;

import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.math.BigDecimal;

@Entity
@Table(name = "LoanProduct")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class LoanProduct {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer loanProductId;

    @NotBlank(message = "Product name is required")
    @Size(max = 50)
    @Column(nullable = false)
    private String productName;

    @NotNull(message = "Interest rate is required")
    @DecimalMin(value = "0.01", message = "Interest rate must be > 0")
    @Column(nullable = false, precision = 5, scale = 2)
    private BigDecimal interestRate;

    @NotNull(message = "Minimum amount is required")
    @Column(nullable = false, precision = 10, scale = 2)
    private BigDecimal minAmount;

    @NotNull(message = "Maximum amount is required")
    @Column(nullable = false, precision = 10, scale = 2)
    private BigDecimal maxAmount;

    @NotNull(message = "Tenure is required")
    @Min(value = 1, message = "Tenure must be at least 1 month")
    @Column(nullable = false)
    private Integer tenure; // in months

}
