/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.bakeryshop.entity;

import jakarta.persistence.Basic;
import jakarta.persistence.CascadeType;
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
@Table(name = "Orders")
@XmlRootElement
@NamedQueries({
    @NamedQuery(name = "Orders.findAll", query = "SELECT o FROM Orders o"),
    @NamedQuery(name = "Orders.findByOrderID", query = "SELECT o FROM Orders o WHERE o.orderID = :orderID"),
    @NamedQuery(name = "Orders.findByOrderDate", query = "SELECT o FROM Orders o WHERE o.orderDate = :orderDate"),
    @NamedQuery(name = "Orders.findBySubTotal", query = "SELECT o FROM Orders o WHERE o.subTotal = :subTotal"),
    @NamedQuery(name = "Orders.findByDiscountAmount", query = "SELECT o FROM Orders o WHERE o.discountAmount = :discountAmount"),
    @NamedQuery(name = "Orders.findByDeliveryMethod", query = "SELECT o FROM Orders o WHERE o.deliveryMethod = :deliveryMethod"),
    @NamedQuery(name = "Orders.findByShippingFee", query = "SELECT o FROM Orders o WHERE o.shippingFee = :shippingFee"),
    @NamedQuery(name = "Orders.findByPointsUsed", query = "SELECT o FROM Orders o WHERE o.pointsUsed = :pointsUsed"),
    @NamedQuery(name = "Orders.findByPointsDiscount", query = "SELECT o FROM Orders o WHERE o.pointsDiscount = :pointsDiscount"),
    @NamedQuery(name = "Orders.findByPointsEarned", query = "SELECT o FROM Orders o WHERE o.pointsEarned = :pointsEarned"),
    @NamedQuery(name = "Orders.findByTotalAmount", query = "SELECT o FROM Orders o WHERE o.totalAmount = :totalAmount"),
    @NamedQuery(name = "Orders.findByOrderStatus", query = "SELECT o FROM Orders o WHERE o.orderStatus = :orderStatus"),
    @NamedQuery(name = "Orders.findByShippingAddress", query = "SELECT o FROM Orders o WHERE o.shippingAddress = :shippingAddress"),
    @NamedQuery(name = "Orders.findByNote", query = "SELECT o FROM Orders o WHERE o.note = :note")})
public class Orders implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "OrderID")
    private Integer orderID;
    @Basic(optional = false)
    @NotNull
    @Column(name = "OrderDate")
    @Temporal(TemporalType.TIMESTAMP)
    private Date orderDate;
    // @Max(value=?)  @Min(value=?)//if you know range of your decimal fields consider using these annotations to enforce field validation
    @Basic(optional = false)
    @NotNull
    @Column(name = "SubTotal")
    private BigDecimal subTotal;
    @Basic(optional = false)
    @NotNull
    @Column(name = "DiscountAmount")
    private BigDecimal discountAmount;
    @Basic(optional = false)
    @NotNull
    @Size(min = 1, max = 20)
    @Column(name = "DeliveryMethod")
    private String deliveryMethod;
    @Basic(optional = false)
    @NotNull
    @Column(name = "ShippingFee")
    private BigDecimal shippingFee;
    @Basic(optional = false)
    @NotNull
    @Column(name = "PointsUsed")
    private int pointsUsed;
    @Basic(optional = false)
    @NotNull
    @Column(name = "PointsDiscount")
    private BigDecimal pointsDiscount;
    @Basic(optional = false)
    @NotNull
    @Column(name = "PointsEarned")
    private int pointsEarned;
    @Basic(optional = false)
    @NotNull
    @Column(name = "TotalAmount")
    private BigDecimal totalAmount;
    @Basic(optional = false)
    @NotNull
    @Size(min = 1, max = 30)
    @Column(name = "OrderStatus")
    private String orderStatus;
    @Size(max = 255)
    @Column(name = "ShippingAddress")
    private String shippingAddress;
    @Size(max = 500)
    @Column(name = "Note")
    private String note;
    @JoinColumn(name = "CustomerID", referencedColumnName = "CustomerID")
    @ManyToOne(optional = false)
    private Customers customerID;
    @JoinColumn(name = "PromotionID", referencedColumnName = "PromotionID")
    @ManyToOne
    private Promotions promotionID;
    @JoinColumn(name = "StaffID", referencedColumnName = "UserID")
    @ManyToOne
    private Users staffID;
    @OneToMany(cascade = CascadeType.ALL, mappedBy = "orderID")
    private Collection<OrderDetails> orderDetailsCollection;
    @OneToMany(cascade = CascadeType.ALL, mappedBy = "orderID")
    private Collection<Payments> paymentsCollection;
    @OneToMany(mappedBy = "orderID")
    private Collection<LoyaltyTransactions> loyaltyTransactionsCollection;
    @OneToMany(cascade = CascadeType.ALL, mappedBy = "orderID")
    private Collection<Reviews> reviewsCollection;

    public Orders() {
    }

    public Orders(Integer orderID) {
        this.orderID = orderID;
    }

    public Orders(Integer orderID, Date orderDate, BigDecimal subTotal, BigDecimal discountAmount, String deliveryMethod, BigDecimal shippingFee, int pointsUsed, BigDecimal pointsDiscount, int pointsEarned, BigDecimal totalAmount, String orderStatus) {
        this.orderID = orderID;
        this.orderDate = orderDate;
        this.subTotal = subTotal;
        this.discountAmount = discountAmount;
        this.deliveryMethod = deliveryMethod;
        this.shippingFee = shippingFee;
        this.pointsUsed = pointsUsed;
        this.pointsDiscount = pointsDiscount;
        this.pointsEarned = pointsEarned;
        this.totalAmount = totalAmount;
        this.orderStatus = orderStatus;
    }

    public Integer getOrderID() {
        return orderID;
    }

    public void setOrderID(Integer orderID) {
        this.orderID = orderID;
    }

    public Date getOrderDate() {
        return orderDate;
    }

    public void setOrderDate(Date orderDate) {
        this.orderDate = orderDate;
    }

    public BigDecimal getSubTotal() {
        return subTotal;
    }

    public void setSubTotal(BigDecimal subTotal) {
        this.subTotal = subTotal;
    }

    public BigDecimal getDiscountAmount() {
        return discountAmount;
    }

    public void setDiscountAmount(BigDecimal discountAmount) {
        this.discountAmount = discountAmount;
    }

    public String getDeliveryMethod() {
        return deliveryMethod;
    }

    public void setDeliveryMethod(String deliveryMethod) {
        this.deliveryMethod = deliveryMethod;
    }

    public BigDecimal getShippingFee() {
        return shippingFee;
    }

    public void setShippingFee(BigDecimal shippingFee) {
        this.shippingFee = shippingFee;
    }

    public int getPointsUsed() {
        return pointsUsed;
    }

    public void setPointsUsed(int pointsUsed) {
        this.pointsUsed = pointsUsed;
    }

    public BigDecimal getPointsDiscount() {
        return pointsDiscount;
    }

    public void setPointsDiscount(BigDecimal pointsDiscount) {
        this.pointsDiscount = pointsDiscount;
    }

    public int getPointsEarned() {
        return pointsEarned;
    }

    public void setPointsEarned(int pointsEarned) {
        this.pointsEarned = pointsEarned;
    }

    public BigDecimal getTotalAmount() {
        return totalAmount;
    }

    public void setTotalAmount(BigDecimal totalAmount) {
        this.totalAmount = totalAmount;
    }

    public String getOrderStatus() {
        return orderStatus;
    }

    public void setOrderStatus(String orderStatus) {
        this.orderStatus = orderStatus;
    }

    public String getShippingAddress() {
        return shippingAddress;
    }

    public void setShippingAddress(String shippingAddress) {
        this.shippingAddress = shippingAddress;
    }

    public String getNote() {
        return note;
    }

    public void setNote(String note) {
        this.note = note;
    }

    public Customers getCustomerID() {
        return customerID;
    }

    public void setCustomerID(Customers customerID) {
        this.customerID = customerID;
    }

    public Promotions getPromotionID() {
        return promotionID;
    }

    public void setPromotionID(Promotions promotionID) {
        this.promotionID = promotionID;
    }

    public Users getStaffID() {
        return staffID;
    }

    public void setStaffID(Users staffID) {
        this.staffID = staffID;
    }

    @XmlTransient
    public Collection<OrderDetails> getOrderDetailsCollection() {
        return orderDetailsCollection;
    }

    public void setOrderDetailsCollection(Collection<OrderDetails> orderDetailsCollection) {
        this.orderDetailsCollection = orderDetailsCollection;
    }

    @XmlTransient
    public Collection<Payments> getPaymentsCollection() {
        return paymentsCollection;
    }

    public void setPaymentsCollection(Collection<Payments> paymentsCollection) {
        this.paymentsCollection = paymentsCollection;
    }

    @XmlTransient
    public Collection<LoyaltyTransactions> getLoyaltyTransactionsCollection() {
        return loyaltyTransactionsCollection;
    }

    public void setLoyaltyTransactionsCollection(Collection<LoyaltyTransactions> loyaltyTransactionsCollection) {
        this.loyaltyTransactionsCollection = loyaltyTransactionsCollection;
    }

    @XmlTransient
    public Collection<Reviews> getReviewsCollection() {
        return reviewsCollection;
    }

    public void setReviewsCollection(Collection<Reviews> reviewsCollection) {
        this.reviewsCollection = reviewsCollection;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (orderID != null ? orderID.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Orders)) {
            return false;
        }
        Orders other = (Orders) object;
        if ((this.orderID == null && other.orderID != null) || (this.orderID != null && !this.orderID.equals(other.orderID))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "com.bakeryshop.entity.Orders[ orderID=" + orderID + " ]";
    }
    
}
