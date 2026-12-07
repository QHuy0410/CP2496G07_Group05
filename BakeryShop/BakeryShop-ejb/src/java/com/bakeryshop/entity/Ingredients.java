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
@Table(name = "Ingredients")
@XmlRootElement
@NamedQueries({
    @NamedQuery(name = "Ingredients.findAll", query = "SELECT i FROM Ingredients i"),
    @NamedQuery(name = "Ingredients.findByIngredientID", query = "SELECT i FROM Ingredients i WHERE i.ingredientID = :ingredientID"),
    @NamedQuery(name = "Ingredients.findByIngredientName", query = "SELECT i FROM Ingredients i WHERE i.ingredientName = :ingredientName"),
    @NamedQuery(name = "Ingredients.findByUnit", query = "SELECT i FROM Ingredients i WHERE i.unit = :unit"),
    @NamedQuery(name = "Ingredients.findByStockQuantity", query = "SELECT i FROM Ingredients i WHERE i.stockQuantity = :stockQuantity"),
    @NamedQuery(name = "Ingredients.findByPurchasePrice", query = "SELECT i FROM Ingredients i WHERE i.purchasePrice = :purchasePrice"),
    @NamedQuery(name = "Ingredients.findByAverageCost", query = "SELECT i FROM Ingredients i WHERE i.averageCost = :averageCost"),
    @NamedQuery(name = "Ingredients.findByIsActive", query = "SELECT i FROM Ingredients i WHERE i.isActive = :isActive")})
public class Ingredients implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "IngredientID")
    private Integer ingredientID;
    @Basic(optional = false)
    @NotNull
    @Size(min = 1, max = 150)
    @Column(name = "IngredientName")
    private String ingredientName;
    @Basic(optional = false)
    @NotNull
    @Size(min = 1, max = 30)
    @Column(name = "Unit")
    private String unit;
    // @Max(value=?)  @Min(value=?)//if you know range of your decimal fields consider using these annotations to enforce field validation
    @Basic(optional = false)
    @NotNull
    @Column(name = "StockQuantity")
    private BigDecimal stockQuantity;
    @Basic(optional = false)
    @NotNull
    @Column(name = "PurchasePrice")
    private BigDecimal purchasePrice;
    @Basic(optional = false)
    @NotNull
    @Column(name = "AverageCost")
    private BigDecimal averageCost;
    @Basic(optional = false)
    @NotNull
    @Column(name = "IsActive")
    private boolean isActive;
    @OneToMany(cascade = CascadeType.ALL, mappedBy = "ingredientID")
    private Collection<StockImports> stockImportsCollection;
    @OneToMany(cascade = CascadeType.ALL, mappedBy = "ingredientID")
    private Collection<Recipes> recipesCollection;

    public Ingredients() {
    }

    public Ingredients(Integer ingredientID) {
        this.ingredientID = ingredientID;
    }

    public Ingredients(Integer ingredientID, String ingredientName, String unit, BigDecimal stockQuantity, BigDecimal purchasePrice, BigDecimal averageCost, boolean isActive) {
        this.ingredientID = ingredientID;
        this.ingredientName = ingredientName;
        this.unit = unit;
        this.stockQuantity = stockQuantity;
        this.purchasePrice = purchasePrice;
        this.averageCost = averageCost;
        this.isActive = isActive;
    }

    public Integer getIngredientID() {
        return ingredientID;
    }

    public void setIngredientID(Integer ingredientID) {
        this.ingredientID = ingredientID;
    }

    public String getIngredientName() {
        return ingredientName;
    }

    public void setIngredientName(String ingredientName) {
        this.ingredientName = ingredientName;
    }

    public String getUnit() {
        return unit;
    }

    public void setUnit(String unit) {
        this.unit = unit;
    }

    public BigDecimal getStockQuantity() {
        return stockQuantity;
    }

    public void setStockQuantity(BigDecimal stockQuantity) {
        this.stockQuantity = stockQuantity;
    }

    public BigDecimal getPurchasePrice() {
        return purchasePrice;
    }

    public void setPurchasePrice(BigDecimal purchasePrice) {
        this.purchasePrice = purchasePrice;
    }

    public BigDecimal getAverageCost() {
        return averageCost;
    }

    public void setAverageCost(BigDecimal averageCost) {
        this.averageCost = averageCost;
    }

    public boolean getIsActive() {
        return isActive;
    }

    public void setIsActive(boolean isActive) {
        this.isActive = isActive;
    }

    @XmlTransient
    public Collection<StockImports> getStockImportsCollection() {
        return stockImportsCollection;
    }

    public void setStockImportsCollection(Collection<StockImports> stockImportsCollection) {
        this.stockImportsCollection = stockImportsCollection;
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
        hash += (ingredientID != null ? ingredientID.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Ingredients)) {
            return false;
        }
        Ingredients other = (Ingredients) object;
        if ((this.ingredientID == null && other.ingredientID != null) || (this.ingredientID != null && !this.ingredientID.equals(other.ingredientID))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "com.bakeryshop.entity.Ingredients[ ingredientID=" + ingredientID + " ]";
    }
    
}
