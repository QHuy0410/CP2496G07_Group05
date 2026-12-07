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
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;
import jakarta.persistence.Temporal;
import jakarta.persistence.TemporalType;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import jakarta.xml.bind.annotation.XmlRootElement;
import jakarta.xml.bind.annotation.XmlTransient;
import java.io.Serializable;
import java.math.BigDecimal;
import java.util.Collection;
import java.util.Date;

/**
 *
 * @author ACER
 */
@Entity
@Table(name = "CustomCakeRequests")
@XmlRootElement
@NamedQueries({
    @NamedQuery(name = "CustomCakeRequests.findAll", query = "SELECT c FROM CustomCakeRequests c"),
    @NamedQuery(name = "CustomCakeRequests.findByRequestID", query = "SELECT c FROM CustomCakeRequests c WHERE c.requestID = :requestID"),
    @NamedQuery(name = "CustomCakeRequests.findByCakeSize", query = "SELECT c FROM CustomCakeRequests c WHERE c.cakeSize = :cakeSize"),
    @NamedQuery(name = "CustomCakeRequests.findByCakeColor", query = "SELECT c FROM CustomCakeRequests c WHERE c.cakeColor = :cakeColor"),
    @NamedQuery(name = "CustomCakeRequests.findByTheme", query = "SELECT c FROM CustomCakeRequests c WHERE c.theme = :theme"),
    @NamedQuery(name = "CustomCakeRequests.findByMessageText", query = "SELECT c FROM CustomCakeRequests c WHERE c.messageText = :messageText"),
    @NamedQuery(name = "CustomCakeRequests.findBySampleImageURL", query = "SELECT c FROM CustomCakeRequests c WHERE c.sampleImageURL = :sampleImageURL"),
    @NamedQuery(name = "CustomCakeRequests.findByBudget", query = "SELECT c FROM CustomCakeRequests c WHERE c.budget = :budget"),
    @NamedQuery(name = "CustomCakeRequests.findByRequestedDate", query = "SELECT c FROM CustomCakeRequests c WHERE c.requestedDate = :requestedDate"),
    @NamedQuery(name = "CustomCakeRequests.findByNote", query = "SELECT c FROM CustomCakeRequests c WHERE c.note = :note"),
    @NamedQuery(name = "CustomCakeRequests.findByStaffNote", query = "SELECT c FROM CustomCakeRequests c WHERE c.staffNote = :staffNote"),
    @NamedQuery(name = "CustomCakeRequests.findByStatus", query = "SELECT c FROM CustomCakeRequests c WHERE c.status = :status"),
    @NamedQuery(name = "CustomCakeRequests.findByQuotedPrice", query = "SELECT c FROM CustomCakeRequests c WHERE c.quotedPrice = :quotedPrice"),
    @NamedQuery(name = "CustomCakeRequests.findByPaymentStatus", query = "SELECT c FROM CustomCakeRequests c WHERE c.paymentStatus = :paymentStatus"),
    @NamedQuery(name = "CustomCakeRequests.findByTransactionCode", query = "SELECT c FROM CustomCakeRequests c WHERE c.transactionCode = :transactionCode"),
    @NamedQuery(name = "CustomCakeRequests.findByPaidAt", query = "SELECT c FROM CustomCakeRequests c WHERE c.paidAt = :paidAt"),
    @NamedQuery(name = "CustomCakeRequests.findByCreatedAt", query = "SELECT c FROM CustomCakeRequests c WHERE c.createdAt = :createdAt")})
public class CustomCakeRequests implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "RequestID")
    private Integer requestID;
    @Size(max = 50)
    @Column(name = "CakeSize")
    private String cakeSize;
    @Size(max = 100)
    @Column(name = "CakeColor")
    private String cakeColor;
    @Size(max = 200)
    @Column(name = "Theme")
    private String theme;
    @Size(max = 500)
    @Column(name = "MessageText")
    private String messageText;
    @Size(max = 500)
    @Column(name = "SampleImageURL")
    private String sampleImageURL;
    // @Max(value=?)  @Min(value=?)//if you know range of your decimal fields consider using these annotations to enforce field validation
    @Column(name = "Budget")
    private BigDecimal budget;
    @Column(name = "RequestedDate")
    @Temporal(TemporalType.TIMESTAMP)
    private Date requestedDate;
    @Size(max = 1000)
    @Column(name = "Note")
    private String note;
    @Size(max = 500)
    @Column(name = "StaffNote")
    private String staffNote;
    @Basic(optional = false)
    @NotNull
    @Size(min = 1, max = 30)
    @Column(name = "Status")
    private String status;
    @Column(name = "QuotedPrice")
    private BigDecimal quotedPrice;
    @Basic(optional = false)
    @NotNull
    @Size(min = 1, max = 30)
    @Column(name = "PaymentStatus")
    private String paymentStatus;
    @Size(max = 100)
    @Column(name = "TransactionCode")
    private String transactionCode;
    @Column(name = "PaidAt")
    @Temporal(TemporalType.TIMESTAMP)
    private Date paidAt;
    @Basic(optional = false)
    @NotNull
    @Column(name = "CreatedAt")
    @Temporal(TemporalType.TIMESTAMP)
    private Date createdAt;
    @OneToMany(mappedBy = "requestID")
    private Collection<Production> productionCollection;
    @JoinColumn(name = "CustomerID", referencedColumnName = "CustomerID")
    @ManyToOne(optional = false)
    private Customers customerID;
    @JoinColumn(name = "StaffID", referencedColumnName = "UserID")
    @ManyToOne
    private Users staffID;
    @OneToMany(mappedBy = "requestID")
    private Collection<Recipes> recipesCollection;

    public CustomCakeRequests() {
    }

    public CustomCakeRequests(Integer requestID) {
        this.requestID = requestID;
    }

    public CustomCakeRequests(Integer requestID, String status, String paymentStatus, Date createdAt) {
        this.requestID = requestID;
        this.status = status;
        this.paymentStatus = paymentStatus;
        this.createdAt = createdAt;
    }

    public Integer getRequestID() {
        return requestID;
    }

    public void setRequestID(Integer requestID) {
        this.requestID = requestID;
    }

    public String getCakeSize() {
        return cakeSize;
    }

    public void setCakeSize(String cakeSize) {
        this.cakeSize = cakeSize;
    }

    public String getCakeColor() {
        return cakeColor;
    }

    public void setCakeColor(String cakeColor) {
        this.cakeColor = cakeColor;
    }

    public String getTheme() {
        return theme;
    }

    public void setTheme(String theme) {
        this.theme = theme;
    }

    public String getMessageText() {
        return messageText;
    }

    public void setMessageText(String messageText) {
        this.messageText = messageText;
    }

    public String getSampleImageURL() {
        return sampleImageURL;
    }

    public void setSampleImageURL(String sampleImageURL) {
        this.sampleImageURL = sampleImageURL;
    }

    public BigDecimal getBudget() {
        return budget;
    }

    public void setBudget(BigDecimal budget) {
        this.budget = budget;
    }

    public Date getRequestedDate() {
        return requestedDate;
    }

    public void setRequestedDate(Date requestedDate) {
        this.requestedDate = requestedDate;
    }

    public String getNote() {
        return note;
    }

    public void setNote(String note) {
        this.note = note;
    }

    public String getStaffNote() {
        return staffNote;
    }

    public void setStaffNote(String staffNote) {
        this.staffNote = staffNote;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public BigDecimal getQuotedPrice() {
        return quotedPrice;
    }

    public void setQuotedPrice(BigDecimal quotedPrice) {
        this.quotedPrice = quotedPrice;
    }

    public String getPaymentStatus() {
        return paymentStatus;
    }

    public void setPaymentStatus(String paymentStatus) {
        this.paymentStatus = paymentStatus;
    }

    public String getTransactionCode() {
        return transactionCode;
    }

    public void setTransactionCode(String transactionCode) {
        this.transactionCode = transactionCode;
    }

    public Date getPaidAt() {
        return paidAt;
    }

    public void setPaidAt(Date paidAt) {
        this.paidAt = paidAt;
    }

    public Date getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Date createdAt) {
        this.createdAt = createdAt;
    }

    @XmlTransient
    public Collection<Production> getProductionCollection() {
        return productionCollection;
    }

    public void setProductionCollection(Collection<Production> productionCollection) {
        this.productionCollection = productionCollection;
    }

    public Customers getCustomerID() {
        return customerID;
    }

    public void setCustomerID(Customers customerID) {
        this.customerID = customerID;
    }

    public Users getStaffID() {
        return staffID;
    }

    public void setStaffID(Users staffID) {
        this.staffID = staffID;
    }

    @XmlTransient
    public Collection<Recipes> getRecipesCollection() {
        return recipesCollection;
    }

    public void setRecipesCollection(Collection<Recipes> recipesCollection) {
        this.recipesCollection = recipesCollection;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (requestID != null ? requestID.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof CustomCakeRequests)) {
            return false;
        }
        CustomCakeRequests other = (CustomCakeRequests) object;
        if ((this.requestID == null && other.requestID != null) || (this.requestID != null && !this.requestID.equals(other.requestID))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "com.bakeryshop.entity.CustomCakeRequests[ requestID=" + requestID + " ]";
    }
    
}
