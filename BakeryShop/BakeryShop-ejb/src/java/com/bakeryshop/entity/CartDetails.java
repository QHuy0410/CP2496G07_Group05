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
import jakarta.validation.constraints.NotNull;
import jakarta.xml.bind.annotation.XmlRootElement;
import java.io.Serializable;

/**
 *
 * @author ACER
 */
@Entity
@Table(name = "CartDetails")
@XmlRootElement
@NamedQueries({
    @NamedQuery(name = "CartDetails.findAll", query = "SELECT c FROM CartDetails c"),
    @NamedQuery(name = "CartDetails.findByCartDetailID", query = "SELECT c FROM CartDetails c WHERE c.cartDetailID = :cartDetailID"),
    @NamedQuery(name = "CartDetails.findByQuantity", query = "SELECT c FROM CartDetails c WHERE c.quantity = :quantity")})
public class CartDetails implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "CartDetailID")
    private Integer cartDetailID;
    @Basic(optional = false)
    @NotNull
    @Column(name = "Quantity")
    private int quantity;
    @JoinColumn(name = "CartID", referencedColumnName = "CartID")
    @ManyToOne(optional = false)
    private Carts cartID;
    @JoinColumn(name = "ProductID", referencedColumnName = "ProductID")
    @ManyToOne(optional = false)
    private Products productID;

    public CartDetails() {
    }

    public CartDetails(Integer cartDetailID) {
        this.cartDetailID = cartDetailID;
    }

    public CartDetails(Integer cartDetailID, int quantity) {
        this.cartDetailID = cartDetailID;
        this.quantity = quantity;
    }

    public Integer getCartDetailID() {
        return cartDetailID;
    }

    public void setCartDetailID(Integer cartDetailID) {
        this.cartDetailID = cartDetailID;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public Carts getCartID() {
        return cartID;
    }

    public void setCartID(Carts cartID) {
        this.cartID = cartID;
    }

    public Products getProductID() {
        return productID;
    }

    public void setProductID(Products productID) {
        this.productID = productID;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (cartDetailID != null ? cartDetailID.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof CartDetails)) {
            return false;
        }
        CartDetails other = (CartDetails) object;
        if ((this.cartDetailID == null && other.cartDetailID != null) || (this.cartDetailID != null && !this.cartDetailID.equals(other.cartDetailID))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "com.bakeryshop.entity.CartDetails[ cartDetailID=" + cartDetailID + " ]";
    }
    
}
