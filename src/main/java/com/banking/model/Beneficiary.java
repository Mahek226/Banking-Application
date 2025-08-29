package com.banking.model;

import java.util.Date;

public class Beneficiary {
    private int id;
    private int ownerUserId;
    private int beneficiaryUserId;
    private int beneficiaryAccountId;
    private String beneficiaryAccountNumber;
    private String nickname;
    private Date createdAt;

    public Beneficiary() {}

    public Beneficiary(int id, int ownerUserId, int beneficiaryUserId, int beneficiaryAccountId, String nickname) {
        this.id = id;
        this.ownerUserId = ownerUserId;
        this.beneficiaryUserId = beneficiaryUserId;
        this.beneficiaryAccountId = beneficiaryAccountId;
        this.nickname = nickname;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getOwnerUserId() { return ownerUserId; }
    public void setOwnerUserId(int ownerUserId) { this.ownerUserId = ownerUserId; }

    public int getBeneficiaryUserId() { return beneficiaryUserId; }
    public void setBeneficiaryUserId(int beneficiaryUserId) { this.beneficiaryUserId = beneficiaryUserId; }

    public int getBeneficiaryAccountId() { return beneficiaryAccountId; }
    public void setBeneficiaryAccountId(int beneficiaryAccountId) { this.beneficiaryAccountId = beneficiaryAccountId; }

    public String getBeneficiaryAccountNumber() { return beneficiaryAccountNumber; }
    public void setBeneficiaryAccountNumber(String beneficiaryAccountNumber) { this.beneficiaryAccountNumber = beneficiaryAccountNumber; }

    public String getNickname() { return nickname; }
    public void setNickname(String nickname) { this.nickname = nickname; }

    public Date getCreatedAt() { return createdAt; }
    public void setCreatedAt(Date createdAt) { this.createdAt = createdAt; }
}