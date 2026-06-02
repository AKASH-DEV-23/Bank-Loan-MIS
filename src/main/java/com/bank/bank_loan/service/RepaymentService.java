package com.bank.bank_loan.service;

import com.bank.bank_loan.entity.LoanApplication;
import com.bank.bank_loan.entity.PaymentStatus;
import com.bank.bank_loan.entity.Repayment;
import com.bank.bank_loan.repository.RepaymentRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.math.MathContext;
import java.math.RoundingMode;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

@Service
@Transactional
public class RepaymentService {

    @Autowired
    private RepaymentRepository repaymentRepository;


    public List<Repayment> generateRepaymentSchedule(LoanApplication application) {
        BigDecimal principal = application.getLoanAmount();
        int tenure = application.getLoanProduct().getTenure();
        BigDecimal annualRate = application.getLoanProduct().getInterestRate();

        BigDecimal monthlyRate = annualRate.divide(BigDecimal.valueOf(1200), 10, RoundingMode.HALF_UP);

        BigDecimal emi;
        if (monthlyRate.compareTo(BigDecimal.ZERO) == 0) {
            emi = principal.divide(BigDecimal.valueOf(tenure), 2, RoundingMode.HALF_UP);
        } else {
            BigDecimal onePlusR = BigDecimal.ONE.add(monthlyRate);
            BigDecimal pow = onePlusR.pow(tenure, new MathContext(10));
            emi = principal.multiply(monthlyRate).multiply(pow)
                    .divide(pow.subtract(BigDecimal.ONE), 2, RoundingMode.HALF_UP);
        }

        List<Repayment> schedule = new ArrayList<>();
        LocalDate dueDate = application.getApplicationDate().plusMonths(1);

        for (int i = 0; i < tenure; i++) {
            Repayment repayment = new Repayment(application, dueDate, emi);
            schedule.add(repaymentRepository.save(repayment));
            dueDate = dueDate.plusMonths(1);
        }
        return schedule;
    }

    public List<Repayment> getScheduleByApplication(Integer applicationId) {
        return repaymentRepository.findByLoanApplication_ApplicationId(applicationId);
    }

    public List<Repayment> getRepaymentsByApplication(LoanApplication application) {
        return repaymentRepository.findByLoanApplication_ApplicationId(application.getApplicationId());
    }

    public Optional<Repayment> getRepaymentById(Integer id) {
        return repaymentRepository.findById(id);
    }

    public Optional<Repayment> getRepaymentById(Long id) {
        return repaymentRepository.findById(id.intValue());
    }

    public Repayment makePayment(Integer repaymentId) {
        Repayment repayment = repaymentRepository.findById(repaymentId)
                .orElseThrow(() -> new RuntimeException("Repayment not found: " + repaymentId));
        repayment.setPaymentStatus(PaymentStatus.COMPLETED);
        repayment.setPaymentDate(LocalDate.now());
        return repaymentRepository.save(repayment);
    }

    public Repayment makePayment(Long repaymentId) {
        return makePayment(repaymentId.intValue());
    }

    public BigDecimal getOutstandingBalance(Integer applicationId) {
        BigDecimal balance = repaymentRepository.findOutstandingBalance(applicationId);
        return balance != null ? balance : BigDecimal.ZERO;
    }

    public BigDecimal getOutstandingBalance(LoanApplication application) {
        return getOutstandingBalance(application.getApplicationId());
    }

    public BigDecimal getOutstandingBalanceForCustomer(com.bank.bank_loan.entity.Customer customer) {
        return repaymentRepository.findByLoanApplication_ApplicationId(-1) // placeholder
                .stream()
                .filter(r -> r.getPaymentStatus() == PaymentStatus.PENDING)
                .map(Repayment::getAmountDue)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
    }

    public List<Repayment> getAllRepayments() {
        return repaymentRepository.findAll();
    }
}
