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
import java.math.BigDecimal;

/**
 *
 * @author ACER
 */
@Entity
@Table(name = "Recipes")
@XmlRootElement
@NamedQueries({
    @NamedQuery(name = "Recipes.findAll", query = "SELECT r FROM Recipes r"),
    @NamedQuery(name = "Recipes.findByRecipeID", query = "SELECT r FROM Recipes r WHERE r.recipeID = :recipeID"),
    @NamedQuery(name = "Recipes.findByQuantityNeeded", query = "SELECT r FROM Recipes r WHERE r.quantityNeeded = :quantityNeeded")})
public class Recipes implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "RecipeID")
    private Integer recipeID;
    // @Max(value=?)  @Min(value=?)//if you know range of your decimal fields consider using these annotations to enforce field validation
    @Basic(optional = false)
    @NotNull
    @Column(name = "QuantityNeeded")
    private BigDecimal quantityNeeded;
    @JoinColumn(name = "RequestID", referencedColumnName = "RequestID")
    @ManyToOne
    private CustomCakeRequests requestID;
    @JoinColumn(name = "IngredientID", referencedColumnName = "IngredientID")
    @ManyToOne(optional = false)
    private Ingredients ingredientID;
    @JoinColumn(name = "ProductID", referencedColumnName = "ProductID")
    @ManyToOne
    private Products productID;

    public Recipes() {
    }

    public Recipes(Integer recipeID) {
        this.recipeID = recipeID;
    }

    public Recipes(Integer recipeID, BigDecimal quantityNeeded) {
        this.recipeID = recipeID;
        this.quantityNeeded = quantityNeeded;
    }

    public Integer getRecipeID() {
        return recipeID;
    }

    public void setRecipeID(Integer recipeID) {
        this.recipeID = recipeID;
    }

    public BigDecimal getQuantityNeeded() {
        return quantityNeeded;
    }

    public void setQuantityNeeded(BigDecimal quantityNeeded) {
        this.quantityNeeded = quantityNeeded;
    }

    public CustomCakeRequests getRequestID() {
        return requestID;
    }

    public void setRequestID(CustomCakeRequests requestID) {
        this.requestID = requestID;
    }

    public Ingredients getIngredientID() {
        return ingredientID;
    }

    public void setIngredientID(Ingredients ingredientID) {
        this.ingredientID = ingredientID;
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
        hash += (recipeID != null ? recipeID.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Recipes)) {
            return false;
        }
        Recipes other = (Recipes) object;
        if ((this.recipeID == null && other.recipeID != null) || (this.recipeID != null && !this.recipeID.equals(other.recipeID))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "com.bakeryshop.entity.Recipes[ recipeID=" + recipeID + " ]";
    }
    
}
