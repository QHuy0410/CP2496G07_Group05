/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.bakeryshop.entity;

import jakarta.persistence.Basic;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.NamedQueries;
import jakarta.persistence.NamedQuery;
import jakarta.persistence.Table;
import jakarta.persistence.Temporal;
import jakarta.persistence.TemporalType;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import jakarta.xml.bind.annotation.XmlRootElement;
import java.io.Serializable;
import java.util.Date;

/**
 *
 * @author ACER
 */
@Entity
@Table(name = "LoyaltyTransactions")
@XmlRootElement
@NamedQueries({
    @NamedQuery(name = "LoyaltyTransactions.findAll", query = "SELECT l FROM LoyaltyTransactions l"),
    @NamedQuery(name = "LoyaltyTransactions.findByTransactionID", query = "SELECT l FROM LoyaltyTransactions l WHERE l.transactionID = :transactionID"),
    @NamedQuery(name = "LoyaltyTransactions.findByPoints", query = "SELECT l FROM LoyaltyTransactions l WHERE l.points = :points"),
    @NamedQuery(name = "LoyaltyTransactions.findByTransactionType", query = "SELECT l FROM LoyaltyTransactions l WHERE l.transactionType = :transactionType"),
    @NamedQuery(name = "LoyaltyTransactions.findByDescription", query = "SELECT l FROM LoyaltyTransactions l WHERE l.description = :description"),
    @NamedQuery(name = "LoyaltyTransactions.findByCreatedAt", query = "SELECT l FROM LoyaltyTransactions l WHERE l.createdAt = :createdAt")})
public class LoyaltyTransactions implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "TransactionID")
    private Integer transactionID;
    @Basic(optional = false)
    @NotNull
    @Column(name = "Points")
    private int points;
    @Basic(optional = false)
    @NotNull
    @Size(min = 1, max = 20)
    @Column(name = "TransactionType")
    private String transactionType;
    @Size(max = 255)
    @Column(name = "Description")
    private String description;
    @Basic(optional = false)
    @NotNull
    @Column(name = "CreatedAt")
    @Temporal(TemporalType.TIMESTAMP)
    private Date createdAt;
    @JoinColumn(name = "CustomerID", referencedColumnName = "CustomerID")
    @ManyToOne(optional = false)
    private Customers customerID;
    @JoinColumn(name = "OrderID", referencedColumnName = "OrderID")
    @ManyToOne
    private Orders orderID;
    @JoinColumn(name = "RewardItemID", referencedColumnName = "RewardItemID")
    @ManyToOne
    private RewardItems rewardItemID;

    public LoyaltyTransactions() {
    }

    public LoyaltyTransactions(Integer transactionID) {
        this.transactionID = transactionID;
    }

    public LoyaltyTransactions(Integer transactionID, int points, String transactionType, Date createdAt) {
        this.transactionID = transactionID;
        this.points = points;
        this.transactionType = transactionType;
        this.createdAt = createdAt;
    }

    public Integer getTransactionID() {
        return transactionID;
    }

    public void setTransactionID(Integer transactionID) {
        this.transactionID = transactionID;
    }

    public int getPoints() {
        return points;
    }

    public void setPoints(int points) {
        this.points = points;
    }

    public String getTransactionType() {
        return transactionType;
    }

    public void setTransactionType(String transactionType) {
        this.transactionType = transactionType;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public Date getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Date createdAt) {
        this.createdAt = createdAt;
    }

    public Customers getCustomerID() {
        return customerID;
    }

    public void setCustomerID(Customers customerID) {
        this.customerID = customerID;
    }

    public Orders getOrderID() {
        return orderID;
    }

    public void setOrderID(Orders orderID) {
        this.orderID = orderID;
    }

    public RewardItems getRewardItemID() {
        return rewardItemID;
    }

    public void setRewardItemID(RewardItems rewardItemID) {
        this.rewardItemID = rewardItemID;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (transactionID != null ? transactionID.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof LoyaltyTransactions)) {
            return false;
        }
        LoyaltyTransactions other = (LoyaltyTransactions) object;
        if ((this.transactionID == null && other.transactionID != null) || (this.transactionID != null && !this.transactionID.equals(other.transactionID))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "com.bakeryshop.entity.LoyaltyTransactions[ transactionID=" + transactionID + " ]";
    }
    
}
