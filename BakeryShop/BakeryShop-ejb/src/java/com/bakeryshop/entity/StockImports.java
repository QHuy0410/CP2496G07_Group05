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
@Table(name = "StockImports")
@XmlRootElement
@NamedQueries({
    @NamedQuery(name = "StockImports.findAll", query = "SELECT s FROM StockImports s"),
    @NamedQuery(name = "StockImports.findByImportID", query = "SELECT s FROM StockImports s WHERE s.importID = :importID"),
    @NamedQuery(name = "StockImports.findByImportQuantity", query = "SELECT s FROM StockImports s WHERE s.importQuantity = :importQuantity"),
    @NamedQuery(name = "StockImports.findByUnitPrice", query = "SELECT s FROM StockImports s WHERE s.unitPrice = :unitPrice"),
    @NamedQuery(name = "StockImports.findByTotalPrice", query = "SELECT s FROM StockImports s WHERE s.totalPrice = :totalPrice"),
    @NamedQuery(name = "StockImports.findByImportDate", query = "SELECT s FROM StockImports s WHERE s.importDate = :importDate"),
    @NamedQuery(name = "StockImports.findByNote", query = "SELECT s FROM StockImports s WHERE s.note = :note")})
public class StockImports implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "ImportID")
    private Integer importID;
    // @Max(value=?)  @Min(value=?)//if you know range of your decimal fields consider using these annotations to enforce field validation
    @Basic(optional = false)
    @NotNull
    @Column(name = "ImportQuantity")
    private BigDecimal importQuantity;
    @Basic(optional = false)
    @NotNull
    @Column(name = "UnitPrice")
    private BigDecimal unitPrice;
    @Column(name = "TotalPrice")
    private BigDecimal totalPrice;
    @Basic(optional = false)
    @NotNull
    @Column(name = "ImportDate")
    @Temporal(TemporalType.TIMESTAMP)
    private Date importDate;
    @Size(max = 500)
    @Column(name = "Note")
    private String note;
    @JoinColumn(name = "IngredientID", referencedColumnName = "IngredientID")
    @ManyToOne(optional = false)
    private Ingredients ingredientID;
    @JoinColumn(name = "StaffID", referencedColumnName = "UserID")
    @ManyToOne
    private Users staffID;

    public StockImports() {
    }

    public StockImports(Integer importID) {
        this.importID = importID;
    }

    public StockImports(Integer importID, BigDecimal importQuantity, BigDecimal unitPrice, Date importDate) {
        this.importID = importID;
        this.importQuantity = importQuantity;
        this.unitPrice = unitPrice;
        this.importDate = importDate;
    }

    public Integer getImportID() {
        return importID;
    }

    public void setImportID(Integer importID) {
        this.importID = importID;
    }

    public BigDecimal getImportQuantity() {
        return importQuantity;
    }

    public void setImportQuantity(BigDecimal importQuantity) {
        this.importQuantity = importQuantity;
    }

    public BigDecimal getUnitPrice() {
        return unitPrice;
    }

    public void setUnitPrice(BigDecimal unitPrice) {
        this.unitPrice = unitPrice;
    }

    public BigDecimal getTotalPrice() {
        return totalPrice;
    }

    public void setTotalPrice(BigDecimal totalPrice) {
        this.totalPrice = totalPrice;
    }

    public Date getImportDate() {
        return importDate;
    }

    public void setImportDate(Date importDate) {
        this.importDate = importDate;
    }

    public String getNote() {
        return note;
    }

    public void setNote(String note) {
        this.note = note;
    }

    public Ingredients getIngredientID() {
        return ingredientID;
    }

    public void setIngredientID(Ingredients ingredientID) {
        this.ingredientID = ingredientID;
    }

    public Users getStaffID() {
        return staffID;
    }

    public void setStaffID(Users staffID) {
        this.staffID = staffID;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (importID != null ? importID.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof StockImports)) {
            return false;
        }
        StockImports other = (StockImports) object;
        if ((this.importID == null && other.importID != null) || (this.importID != null && !this.importID.equals(other.importID))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "com.bakeryshop.entity.StockImports[ importID=" + importID + " ]";
    }
    
}
