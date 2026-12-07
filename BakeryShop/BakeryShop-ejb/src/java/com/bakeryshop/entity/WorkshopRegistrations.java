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
import java.math.BigDecimal;
import java.util.Date;

/**
 *
 * @author ACER
 */
@Entity
@Table(name = "WorkshopRegistrations")
@XmlRootElement
@NamedQueries({
    @NamedQuery(name = "WorkshopRegistrations.findAll", query = "SELECT w FROM WorkshopRegistrations w"),
    @NamedQuery(name = "WorkshopRegistrations.findByRegistrationID", query = "SELECT w FROM WorkshopRegistrations w WHERE w.registrationID = :registrationID"),
    @NamedQuery(name = "WorkshopRegistrations.findByRegistrationDate", query = "SELECT w FROM WorkshopRegistrations w WHERE w.registrationDate = :registrationDate"),
    @NamedQuery(name = "WorkshopRegistrations.findByNumberOfPeople", query = "SELECT w FROM WorkshopRegistrations w WHERE w.numberOfPeople = :numberOfPeople"),
    @NamedQuery(name = "WorkshopRegistrations.findByTotalAmount", query = "SELECT w FROM WorkshopRegistrations w WHERE w.totalAmount = :totalAmount"),
    @NamedQuery(name = "WorkshopRegistrations.findByTransactionCode", query = "SELECT w FROM WorkshopRegistrations w WHERE w.transactionCode = :transactionCode"),
    @NamedQuery(name = "WorkshopRegistrations.findByStatus", query = "SELECT w FROM WorkshopRegistrations w WHERE w.status = :status"),
    @NamedQuery(name = "WorkshopRegistrations.findByCancelReason", query = "SELECT w FROM WorkshopRegistrations w WHERE w.cancelReason = :cancelReason")})
public class WorkshopRegistrations implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "RegistrationID")
    private Integer registrationID;
    @Basic(optional = false)
    @NotNull
    @Column(name = "RegistrationDate")
    @Temporal(TemporalType.TIMESTAMP)
    private Date registrationDate;
    @Basic(optional = false)
    @NotNull
    @Column(name = "NumberOfPeople")
    private int numberOfPeople;
    // @Max(value=?)  @Min(value=?)//if you know range of your decimal fields consider using these annotations to enforce field validation
    @Basic(optional = false)
    @NotNull
    @Column(name = "TotalAmount")
    private BigDecimal totalAmount;
    @Basic(optional = false)
    @NotNull
    @Size(min = 1, max = 100)
    @Column(name = "TransactionCode")
    private String transactionCode;
    @Basic(optional = false)
    @NotNull
    @Size(min = 1, max = 30)
    @Column(name = "Status")
    private String status;
    @Size(max = 500)
    @Column(name = "CancelReason")
    private String cancelReason;
    @JoinColumn(name = "CustomerID", referencedColumnName = "CustomerID")
    @ManyToOne(optional = false)
    private Customers customerID;
    @JoinColumn(name = "WorkshopID", referencedColumnName = "WorkshopID")
    @ManyToOne(optional = false)
    private Workshops workshopID;

    public WorkshopRegistrations() {
    }

    public WorkshopRegistrations(Integer registrationID) {
        this.registrationID = registrationID;
    }

    public WorkshopRegistrations(Integer registrationID, Date registrationDate, int numberOfPeople, BigDecimal totalAmount, String transactionCode, String status) {
        this.registrationID = registrationID;
        this.registrationDate = registrationDate;
        this.numberOfPeople = numberOfPeople;
        this.totalAmount = totalAmount;
        this.transactionCode = transactionCode;
        this.status = status;
    }

    public Integer getRegistrationID() {
        return registrationID;
    }

    public void setRegistrationID(Integer registrationID) {
        this.registrationID = registrationID;
    }

    public Date getRegistrationDate() {
        return registrationDate;
    }

    public void setRegistrationDate(Date registrationDate) {
        this.registrationDate = registrationDate;
    }

    public int getNumberOfPeople() {
        return numberOfPeople;
    }

    public void setNumberOfPeople(int numberOfPeople) {
        this.numberOfPeople = numberOfPeople;
    }

    public BigDecimal getTotalAmount() {
        return totalAmount;
    }

    public void setTotalAmount(BigDecimal totalAmount) {
        this.totalAmount = totalAmount;
    }

    public String getTransactionCode() {
        return transactionCode;
    }

    public void setTransactionCode(String transactionCode) {
        this.transactionCode = transactionCode;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getCancelReason() {
        return cancelReason;
    }

    public void setCancelReason(String cancelReason) {
        this.cancelReason = cancelReason;
    }

    public Customers getCustomerID() {
        return customerID;
    }

    public void setCustomerID(Customers customerID) {
        this.customerID = customerID;
    }

    public Workshops getWorkshopID() {
        return workshopID;
    }

    public void setWorkshopID(Workshops workshopID) {
        this.workshopID = workshopID;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (registrationID != null ? registrationID.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof WorkshopRegistrations)) {
            return false;
        }
        WorkshopRegistrations other = (WorkshopRegistrations) object;
        if ((this.registrationID == null && other.registrationID != null) || (this.registrationID != null && !this.registrationID.equals(other.registrationID))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "com.bakeryshop.entity.WorkshopRegistrations[ registrationID=" + registrationID + " ]";
    }
    
}
