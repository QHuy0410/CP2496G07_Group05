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
import jakarta.persistence.NamedQueries;
import jakarta.persistence.NamedQuery;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import jakarta.xml.bind.annotation.XmlRootElement;
import jakarta.xml.bind.annotation.XmlTransient;
import java.io.Serializable;
import java.math.BigDecimal;
import java.util.Collection;

/**
 *
 * @author ACER
 */
@Entity
@Table(name = "RewardItems")
@XmlRootElement
@NamedQueries({
    @NamedQuery(name = "RewardItems.findAll", query = "SELECT r FROM RewardItems r"),
    @NamedQuery(name = "RewardItems.findByRewardItemID", query = "SELECT r FROM RewardItems r WHERE r.rewardItemID = :rewardItemID"),
    @NamedQuery(name = "RewardItems.findByRewardName", query = "SELECT r FROM RewardItems r WHERE r.rewardName = :rewardName"),
    @NamedQuery(name = "RewardItems.findByDescription", query = "SELECT r FROM RewardItems r WHERE r.description = :description"),
    @NamedQuery(name = "RewardItems.findByRewardType", query = "SELECT r FROM RewardItems r WHERE r.rewardType = :rewardType"),
    @NamedQuery(name = "RewardItems.findByPointsRequired", query = "SELECT r FROM RewardItems r WHERE r.pointsRequired = :pointsRequired"),
    @NamedQuery(name = "RewardItems.findByDiscountAmount", query = "SELECT r FROM RewardItems r WHERE r.discountAmount = :discountAmount"),
    @NamedQuery(name = "RewardItems.findBySize", query = "SELECT r FROM RewardItems r WHERE r.size = :size"),
    @NamedQuery(name = "RewardItems.findByImageURL", query = "SELECT r FROM RewardItems r WHERE r.imageURL = :imageURL"),
    @NamedQuery(name = "RewardItems.findByStockQuantity", query = "SELECT r FROM RewardItems r WHERE r.stockQuantity = :stockQuantity"),
    @NamedQuery(name = "RewardItems.findByIsActive", query = "SELECT r FROM RewardItems r WHERE r.isActive = :isActive")})
public class RewardItems implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "RewardItemID")
    private Integer rewardItemID;
    @Basic(optional = false)
    @NotNull
    @Size(min = 1, max = 150)
    @Column(name = "RewardName")
    private String rewardName;
    @Size(max = 500)
    @Column(name = "Description")
    private String description;
    @Basic(optional = false)
    @NotNull
    @Size(min = 1, max = 20)
    @Column(name = "RewardType")
    private String rewardType;
    @Basic(optional = false)
    @NotNull
    @Column(name = "PointsRequired")
    private int pointsRequired;
    // @Max(value=?)  @Min(value=?)//if you know range of your decimal fields consider using these annotations to enforce field validation
    @Basic(optional = false)
    @NotNull
    @Column(name = "DiscountAmount")
    private BigDecimal discountAmount;
    @Size(max = 50)
    @Column(name = "Size")
    private String size;
    @Size(max = 500)
    @Column(name = "ImageURL")
    private String imageURL;
    @Basic(optional = false)
    @NotNull
    @Column(name = "StockQuantity")
    private int stockQuantity;
    @Basic(optional = false)
    @NotNull
    @Column(name = "IsActive")
    private boolean isActive;
    @OneToMany(mappedBy = "rewardItemID")
    private Collection<OrderDetails> orderDetailsCollection;
    @OneToMany(mappedBy = "rewardItemID")
    private Collection<LoyaltyTransactions> loyaltyTransactionsCollection;

    public RewardItems() {
    }

    public RewardItems(Integer rewardItemID) {
        this.rewardItemID = rewardItemID;
    }

    public RewardItems(Integer rewardItemID, String rewardName, String rewardType, int pointsRequired, BigDecimal discountAmount, int stockQuantity, boolean isActive) {
        this.rewardItemID = rewardItemID;
        this.rewardName = rewardName;
        this.rewardType = rewardType;
        this.pointsRequired = pointsRequired;
        this.discountAmount = discountAmount;
        this.stockQuantity = stockQuantity;
        this.isActive = isActive;
    }

    public Integer getRewardItemID() {
        return rewardItemID;
    }

    public void setRewardItemID(Integer rewardItemID) {
        this.rewardItemID = rewardItemID;
    }

    public String getRewardName() {
        return rewardName;
    }

    public void setRewardName(String rewardName) {
        this.rewardName = rewardName;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getRewardType() {
        return rewardType;
    }

    public void setRewardType(String rewardType) {
        this.rewardType = rewardType;
    }

    public int getPointsRequired() {
        return pointsRequired;
    }

    public void setPointsRequired(int pointsRequired) {
        this.pointsRequired = pointsRequired;
    }

    public BigDecimal getDiscountAmount() {
        return discountAmount;
    }

    public void setDiscountAmount(BigDecimal discountAmount) {
        this.discountAmount = discountAmount;
    }

    public String getSize() {
        return size;
    }

    public void setSize(String size) {
        this.size = size;
    }

    public String getImageURL() {
        return imageURL;
    }

    public void setImageURL(String imageURL) {
        this.imageURL = imageURL;
    }

    public int getStockQuantity() {
        return stockQuantity;
    }

    public void setStockQuantity(int stockQuantity) {
        this.stockQuantity = stockQuantity;
    }

    public boolean getIsActive() {
        return isActive;
    }

    public void setIsActive(boolean isActive) {
        this.isActive = isActive;
    }

    @XmlTransient
    public Collection<OrderDetails> getOrderDetailsCollection() {
        return orderDetailsCollection;
    }

    public void setOrderDetailsCollection(Collection<OrderDetails> orderDetailsCollection) {
        this.orderDetailsCollection = orderDetailsCollection;
    }

    @XmlTransient
    public Collection<LoyaltyTransactions> getLoyaltyTransactionsCollection() {
        return loyaltyTransactionsCollection;
    }

    public void setLoyaltyTransactionsCollection(Collection<LoyaltyTransactions> loyaltyTransactionsCollection) {
        this.loyaltyTransactionsCollection = loyaltyTransactionsCollection;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (rewardItemID != null ? rewardItemID.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof RewardItems)) {
            return false;
        }
        RewardItems other = (RewardItems) object;
        if ((this.rewardItemID == null && other.rewardItemID != null) || (this.rewardItemID != null && !this.rewardItemID.equals(other.rewardItemID))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "com.bakeryshop.entity.RewardItems[ rewardItemID=" + rewardItemID + " ]";
    }
    
}
