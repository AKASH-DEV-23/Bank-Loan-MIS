package com.bank.bank_loan.service;

import com.bank.bank_loan.entity.*;
import com.bank.bank_loan.repository.CustomerRepository;
import com.bank.bank_loan.repository.LoanApplicationRepository;
import com.bank.bank_loan.repository.LoanProductRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

@Service
@Transactional
public class LoanApplicationService {

    @Autowired
    private LoanApplicationRepository loanApplicationRepository;

    @Autowired
    private CustomerRepository customerRepository;

    @Autowired
    private LoanProductRepository loanProductRepository;

    @Autowired
    private RepaymentService repaymentService;

    public Optional<LoanApplication> getApplicationById(Long id) {
        return loanApplicationRepository.findById(id.intValue());
    }


    public List<LoanApplication> getApplicationsByCustomer(Customer customer) {
        return loanApplicationRepository.findByCustomer_CustomerId(customer.getCustomerId());
    }

    public LoanApplication applyForLoan(Integer customerId, Integer loanProductId, java.math.BigDecimal amount) {
        Customer customer = customerRepository.findById(customerId)
                .orElseThrow(() -> new RuntimeException("Customer not found: " + customerId));
        LoanProduct product = loanProductRepository.findById(loanProductId)
                .orElseThrow(() -> new RuntimeException("Loan product not found: " + loanProductId));
        return applyForLoan(customer, product, amount);
    }

    public LoanApplication applyForLoan(Customer customer, LoanProduct product, java.math.BigDecimal amount) {
        LoanApplication application = new LoanApplication();
        application.setCustomer(customer);
        application.setLoanProduct(product);
        application.setLoanAmount(amount);
        application.setApplicationDate(LocalDate.now());
        application.setApprovalStatus(ApprovalStatus.PENDING);
        return loanApplicationRepository.save(application);
    }

    public LoanApplication processApplication(Integer applicationId, ApprovalStatus status) {
        LoanApplication application = loanApplicationRepository.findById(applicationId)
                .orElseThrow(() -> new RuntimeException("Application not found: " + applicationId));
        application.setApprovalStatus(status);
        LoanApplication saved = loanApplicationRepository.save(application);
        if (status == ApprovalStatus.APPROVED) {
            repaymentService.generateRepaymentSchedule(saved);
        }
        return saved;
    }

    public List<LoanApplication> getApplicationsByStatus(ApprovalStatus status) {
        return loanApplicationRepository.findByApprovalStatus(status);
    }


    public List<LoanApplication> getAllApplications() {
        return loanApplicationRepository.findAll();
    }

    public Page<LoanApplication> getApplicationsPage(String keyword,
                                                     ApprovalStatus status,
                                                     Pageable pageable) {
        String searchKeyword = keyword == null ? "" : keyword.trim();
        return loanApplicationRepository.searchApplications(searchKeyword, status, pageable);
    }

    public long countApplications() {
        return loanApplicationRepository.count();
    }

    public long countByStatus(ApprovalStatus status) {
        return loanApplicationRepository.countByApprovalStatus(status);
    }

    public LoanApplication getApplicationById(Integer id) {
        return loanApplicationRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Application not found: " + id));
    }

    public LoanApplication submitApplication(Integer customerId,
                                             Integer loanProductId,
                                             BigDecimal loanAmount) {

        Customer customer = customerRepository.findById(customerId)
                .orElseThrow(() -> new RuntimeException("Customer not found with id: " + customerId));

        LoanProduct loanProduct = loanProductRepository.findById(loanProductId)
                .orElseThrow(() -> new RuntimeException("Loan product not found with id: " + loanProductId));

        LoanApplication application = new LoanApplication();
        application.setCustomer(customer);
        application.setLoanProduct(loanProduct);
        application.setLoanAmount(loanAmount);
        application.setApplicationDate(LocalDate.now());
        application.setApprovalStatus(ApprovalStatus.PENDING);

        return loanApplicationRepository.save(application);
    }

    public List<LoanApplication> getApplicationsByCustomer(Integer customerId) {
        return loanApplicationRepository.findByCustomer_CustomerId(customerId);
    }

}
