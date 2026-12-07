package com.bakeryshop.entity;
import jakarta.persistence.Id;
import jakarta.persistence.Basic;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.NamedQueries;
import jakarta.persistence.NamedQuery;
import jakarta.persistence.Table;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import jakarta.xml.bind.annotation.XmlRootElement;
import java.io.Serializable;
import java.math.BigDecimal;

/**
 *
 * @author ACER
 */
@Entity
@Table(name = "vw_ProductCost")
@XmlRootElement
@NamedQueries({
    @NamedQuery(name = "VwProductCost.findAll",
            query = "SELECT v FROM VwProductCost v"),
    @NamedQuery(name = "VwProductCost.findByProductID",
            query = "SELECT v FROM VwProductCost v WHERE v.productID = :productID"),
    @NamedQuery(name = "VwProductCost.findByProductName",
            query = "SELECT v FROM VwProductCost v WHERE v.productName = :productName"),
    @NamedQuery(name = "VwProductCost.findBySize",
            query = "SELECT v FROM VwProductCost v WHERE v.size = :size"),
    @NamedQuery(name = "VwProductCost.findBySellingPrice",
            query = "SELECT v FROM VwProductCost v WHERE v.sellingPrice = :sellingPrice"),
    @NamedQuery(name = "VwProductCost.findByUnitCost",
            query = "SELECT v FROM VwProductCost v WHERE v.unitCost = :unitCost")
})
public class VwProductCost implements Serializable {

    private static final long serialVersionUID = 1L;

    @Id
    @Column(name = "ProductID")
    private int productID;
    @Basic(optional = false)
    @NotNull
    @Size(min = 1, max = 150)
    @Column(name = "ProductName")
    private String productName;
    @Size(max = 50)
    @Column(name = "Size")
    private String size;
    // @Max(value=?)  @Min(value=?)//if you know range of your decimal fields consider using these annotations to enforce field validation
    @Basic(optional = false)
    @NotNull
    @Column(name = "SellingPrice")
    private BigDecimal sellingPrice;
    @Column(name = "UnitCost")
    private BigDecimal unitCost;

    public VwProductCost() {
    }

    public int getProductID() {
        return productID;
    }

    public void setProductID(int productID) {
        this.productID = productID;
    }

    public String getProductName() {
        return productName;
    }

    public void setProductName(String productName) {
        this.productName = productName;
    }

    public String getSize() {
        return size;
    }

    public void setSize(String size) {
        this.size = size;
    }

    public BigDecimal getSellingPrice() {
        return sellingPrice;
    }

    public void setSellingPrice(BigDecimal sellingPrice) {
        this.sellingPrice = sellingPrice;
    }

    public BigDecimal getUnitCost() {
        return unitCost;
    }

    public void setUnitCost(BigDecimal unitCost) {
        this.unitCost = unitCost;
    }
    
}
