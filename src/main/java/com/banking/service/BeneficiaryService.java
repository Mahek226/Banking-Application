package com.banking.service;

import com.banking.dao.AccountDAO;
import com.banking.dao.BeneficiaryDAO;
import com.banking.model.Account;
import com.banking.model.Beneficiary;
import java.sql.SQLException;
import java.util.List;

public class BeneficiaryService {
    private BeneficiaryDAO beneficiaryDAO;
    private AccountDAO accountDAO;

    public BeneficiaryService() {
        this.beneficiaryDAO = new BeneficiaryDAO();
        this.accountDAO = new AccountDAO();
    }

    public boolean addBeneficiary(Beneficiary beneficiary) throws SQLException {
        if (beneficiary == null || beneficiary.getOwnerUserId() <= 0 || beneficiary.getBeneficiaryAccountNumber() == null || beneficiary.getBeneficiaryAccountNumber().trim().isEmpty()) {
            return false;
        }
        Account benAcc = accountDAO.getAccountByNumber(beneficiary.getBeneficiaryAccountNumber().trim());
        if (benAcc == null) {
            return false;
        }
        if (benAcc.getUserId() == beneficiary.getOwnerUserId()) {
            return false; // Cannot add own account
        }
        beneficiary.setBeneficiaryUserId(benAcc.getUserId());
        beneficiary.setBeneficiaryAccountId(benAcc.getId());
        if (beneficiaryDAO.exists(beneficiary.getOwnerUserId(), beneficiary.getBeneficiaryAccountId())) {
            return false; // Already added
        }
        return beneficiaryDAO.addBeneficiary(beneficiary);
    }

    public List<Beneficiary> getBeneficiariesByOwner(int ownerUserId) throws SQLException {
        if (ownerUserId <= 0) { return null; }
        return beneficiaryDAO.getBeneficiariesByOwner(ownerUserId);
    }

    public boolean deleteBeneficiary(int id, int ownerUserId) throws SQLException {
        if (id <= 0 || ownerUserId <= 0) { return false; }
        return beneficiaryDAO.deleteBeneficiary(id, ownerUserId);
    }
}