package com.bank.bank_loan.service;

import com.bank.bank_loan.entity.ApprovalStatus;
import com.bank.bank_loan.entity.LoanApplication;
import com.bank.bank_loan.entity.PaymentStatus;
import com.bank.bank_loan.entity.Repayment;
import com.bank.bank_loan.repository.CustomerRepository;
import com.bank.bank_loan.repository.LoanApplicationRepository;
import com.bank.bank_loan.repository.LoanProductRepository;
import com.bank.bank_loan.repository.RepaymentRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.bank.bank_loan.entity.ApprovalStatus;

import java.math.BigDecimal;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Service
public class ReportService {

    @Autowired
    private CustomerRepository customerRepository;

    @Autowired
    private LoanApplicationRepository loanApplicationRepository;

    @Autowired
    private LoanProductRepository loanProductRepository;

    @Autowired
    private RepaymentRepository repaymentRepository;

    public Map<String, Object> getLoanReport(String keyword,
                                             ApprovalStatus status,
                                             org.springframework.data.domain.Pageable pageable) {

        Map<String, Object> report = new HashMap<>();

        String searchKeyword = keyword == null ? "" : keyword.trim();

        var applicationPage = loanApplicationRepository.searchApplications(
                searchKeyword,
                status,
                pageable
        );

        report.put("totalApplications", loanApplicationRepository.count());
        report.put("pendingApplications", loanApplicationRepository.countByApprovalStatus(ApprovalStatus.PENDING));
        report.put("approvedApplications", loanApplicationRepository.countByApprovalStatus(ApprovalStatus.APPROVED));
        report.put("rejectedApplications", loanApplicationRepository.countByApprovalStatus(ApprovalStatus.REJECTED));

        report.put("applicationPage", applicationPage);
        report.put("applications", applicationPage.getContent());
        report.put("filteredApplications", applicationPage.getTotalElements());
        report.put("totalPages", applicationPage.getTotalPages());

        return report;
    }

    public Map<String, Object> getRepaymentReport(String keyword,
                                                  PaymentStatus status,
                                                  org.springframework.data.domain.Pageable pageable) {

        Map<String, Object> report = new HashMap<>();

        String searchKeyword = keyword == null ? "" : keyword.trim();

        var repaymentPage = repaymentRepository.searchRepayments(
                searchKeyword,
                status,
                pageable
        );

        report.put("totalRepayments", repaymentRepository.count());
        report.put("completedRepayments", repaymentRepository.countByPaymentStatus(PaymentStatus.COMPLETED));
        report.put("pendingRepayments", repaymentRepository.countByPaymentStatus(PaymentStatus.PENDING));

        report.put("totalCollected", repaymentRepository.sumAmountDueByPaymentStatus(PaymentStatus.COMPLETED));
        report.put("totalOutstanding", repaymentRepository.sumAmountDueByPaymentStatus(PaymentStatus.PENDING));

        report.put("repaymentPage", repaymentPage);
        report.put("repayments", repaymentPage.getContent());
        report.put("filteredRepayments", repaymentPage.getTotalElements());
        report.put("totalPages", repaymentPage.getTotalPages());

        return report;
    }

    public Map<String, Object> getOutstandingLoansReport(String keyword,
                                                         org.springframework.data.domain.Pageable pageable) {

        Map<String, Object> report = new HashMap<>();

        String searchKeyword = keyword == null ? "" : keyword.trim();

        var outstandingLoanPage = loanApplicationRepository.searchApplications(
                searchKeyword,
                ApprovalStatus.APPROVED,
                pageable
        );

        report.put("outstandingLoanPage", outstandingLoanPage);
        report.put("outstandingLoans", outstandingLoanPage.getContent());

        report.put("totalOutstandingLoans", loanApplicationRepository.countByApprovalStatus(ApprovalStatus.APPROVED));
        report.put("filteredOutstandingLoans", outstandingLoanPage.getTotalElements());
        report.put("totalPages", outstandingLoanPage.getTotalPages());

        report.put("totalApprovedLoanAmount",
                loanApplicationRepository.sumLoanAmountByApprovalStatus(ApprovalStatus.APPROVED));

        return report;
    }

    public Map<String, Object> getDashboardStats() {
        Map<String, Object> stats = new HashMap<>();
        stats.put("totalCustomers", customerRepository.count());
        stats.put("totalProducts", loanProductRepository.count());
        stats.put("totalApplications", loanApplicationRepository.count());
        stats.put("approvedLoans", loanApplicationRepository.countByApprovalStatus(ApprovalStatus.APPROVED));
        stats.put("pendingLoans", loanApplicationRepository.countByApprovalStatus(ApprovalStatus.PENDING));
        return stats;
    }
}
