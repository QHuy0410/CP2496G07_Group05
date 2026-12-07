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
import jakarta.persistence.OneToOne;
import jakarta.persistence.Table;
import jakarta.persistence.Temporal;
import jakarta.persistence.TemporalType;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import jakarta.xml.bind.annotation.XmlRootElement;
import jakarta.xml.bind.annotation.XmlTransient;
import java.io.Serializable;
import java.util.Collection;
import java.util.Date;

/**
 *
 * @author ACER
 */
@Entity
@Table(name = "Users")
@XmlRootElement
@NamedQueries({
    @NamedQuery(name = "Users.findAll", query = "SELECT u FROM Users u"),
    @NamedQuery(name = "Users.findByUserID", query = "SELECT u FROM Users u WHERE u.userID = :userID"),
    @NamedQuery(name = "Users.findByUsername", query = "SELECT u FROM Users u WHERE u.username = :username"),
    @NamedQuery(name = "Users.findByPassword", query = "SELECT u FROM Users u WHERE u.password = :password"),
    @NamedQuery(name = "Users.findByEmail", query = "SELECT u FROM Users u WHERE u.email = :email"),
    @NamedQuery(name = "Users.findByRole", query = "SELECT u FROM Users u WHERE u.role = :role"),
    @NamedQuery(name = "Users.findByFullName", query = "SELECT u FROM Users u WHERE u.fullName = :fullName"),
    @NamedQuery(name = "Users.findByPhone", query = "SELECT u FROM Users u WHERE u.phone = :phone"),
    @NamedQuery(name = "Users.findByAddress", query = "SELECT u FROM Users u WHERE u.address = :address"),
    @NamedQuery(name = "Users.findByDateOfBirth", query = "SELECT u FROM Users u WHERE u.dateOfBirth = :dateOfBirth"),
    @NamedQuery(name = "Users.findByHireDate", query = "SELECT u FROM Users u WHERE u.hireDate = :hireDate"),
    @NamedQuery(name = "Users.findByPosition", query = "SELECT u FROM Users u WHERE u.position = :position"),
    @NamedQuery(name = "Users.findByIsActive", query = "SELECT u FROM Users u WHERE u.isActive = :isActive"),
    @NamedQuery(name = "Users.findByCreatedAt", query = "SELECT u FROM Users u WHERE u.createdAt = :createdAt")})
public class Users implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "UserID")
    private Integer userID;
    @Basic(optional = false)
    @NotNull
    @Size(min = 1, max = 100)
    @Column(name = "Username")
    private String username;
    @Basic(optional = false)
    @NotNull
    @Size(min = 1, max = 255)
    @Column(name = "Password")
    private String password;
    // @Pattern(regexp="[a-z0-9!#$%&'*+/=?^_`{|}~-]+(?:\\.[a-z0-9!#$%&'*+/=?^_`{|}~-]+)*@(?:[a-z0-9](?:[a-z0-9-]*[a-z0-9])?\\.)+[a-z0-9](?:[a-z0-9-]*[a-z0-9])?", message="Invalid email")//if the field contains email address consider using this annotation to enforce field validation
    @Basic(optional = false)
    @NotNull
    @Size(min = 1, max = 100)
    @Column(name = "Email")
    private String email;
    @Basic(optional = false)
    @NotNull
    @Size(min = 1, max = 20)
    @Column(name = "Role")
    private String role;
    @Size(max = 100)
    @Column(name = "FullName")
    private String fullName;
    // @Pattern(regexp="^\\(?(\\d{3})\\)?[- ]?(\\d{3})[- ]?(\\d{4})$", message="Invalid phone/fax format, should be as xxx-xxx-xxxx")//if the field contains phone or fax number consider using this annotation to enforce field validation
    @Size(max = 15)
    @Column(name = "Phone")
    private String phone;
    @Size(max = 255)
    @Column(name = "Address")
    private String address;
    @Column(name = "DateOfBirth")
    @Temporal(TemporalType.DATE)
    private Date dateOfBirth;
    @Column(name = "HireDate")
    @Temporal(TemporalType.DATE)
    private Date hireDate;
    @Size(max = 100)
    @Column(name = "Position")
    private String position;
    @Basic(optional = false)
    @NotNull
    @Column(name = "IsActive")
    private boolean isActive;
    @Basic(optional = false)
    @NotNull
    @Column(name = "CreatedAt")
    @Temporal(TemporalType.TIMESTAMP)
    private Date createdAt;
    @OneToMany(mappedBy = "staffID")
    private Collection<Orders> ordersCollection;
    @OneToMany(mappedBy = "staffID")
    private Collection<Production> productionCollection;
    @OneToMany(cascade = CascadeType.ALL, mappedBy = "staffID")
    private Collection<LeaveRequests> leaveRequestsCollection;
    @OneToMany(mappedBy = "approvedBy")
    private Collection<LeaveRequests> leaveRequestsCollection1;
    @OneToMany(mappedBy = "staffID")
    private Collection<ChatMessages> chatMessagesCollection;
    @OneToMany(mappedBy = "senderUserID")
    private Collection<ChatMessages> chatMessagesCollection1;
    @OneToMany(mappedBy = "staffID")
    private Collection<Workshops> workshopsCollection;
    @OneToMany(mappedBy = "staffID")
    private Collection<StockImports> stockImportsCollection;
    @OneToMany(mappedBy = "staffID")
    private Collection<CustomCakeRequests> customCakeRequestsCollection;
    @OneToOne(cascade = CascadeType.ALL, mappedBy = "userID")
    private Customers customers;
    @OneToMany(cascade = CascadeType.ALL, mappedBy = "staffID")
    private Collection<WorkSchedules> workSchedulesCollection;

    public Users() {
    }

    public Users(Integer userID) {
        this.userID = userID;
    }

    public Users(Integer userID, String username, String password, String email, String role, boolean isActive, Date createdAt) {
        this.userID = userID;
        this.username = username;
        this.password = password;
        this.email = email;
        this.role = role;
        this.isActive = isActive;
        this.createdAt = createdAt;
    }

    public Integer getUserID() {
        return userID;
    }

    public void setUserID(Integer userID) {
        this.userID = userID;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public Date getDateOfBirth() {
        return dateOfBirth;
    }

    public void setDateOfBirth(Date dateOfBirth) {
        this.dateOfBirth = dateOfBirth;
    }

    public Date getHireDate() {
        return hireDate;
    }

    public void setHireDate(Date hireDate) {
        this.hireDate = hireDate;
    }

    public String getPosition() {
        return position;
    }

    public void setPosition(String position) {
        this.position = position;
    }

    public boolean getIsActive() {
        return isActive;
    }

    public void setIsActive(boolean isActive) {
        this.isActive = isActive;
    }

    public Date getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Date createdAt) {
        this.createdAt = createdAt;
    }

    @XmlTransient
    public Collection<Orders> getOrdersCollection() {
        return ordersCollection;
    }

    public void setOrdersCollection(Collection<Orders> ordersCollection) {
        this.ordersCollection = ordersCollection;
    }

    @XmlTransient
    public Collection<Production> getProductionCollection() {
        return productionCollection;
    }

    public void setProductionCollection(Collection<Production> productionCollection) {
        this.productionCollection = productionCollection;
    }

    @XmlTransient
    public Collection<LeaveRequests> getLeaveRequestsCollection() {
        return leaveRequestsCollection;
    }

    public void setLeaveRequestsCollection(Collection<LeaveRequests> leaveRequestsCollection) {
        this.leaveRequestsCollection = leaveRequestsCollection;
    }

    @XmlTransient
    public Collection<LeaveRequests> getLeaveRequestsCollection1() {
        return leaveRequestsCollection1;
    }

    public void setLeaveRequestsCollection1(Collection<LeaveRequests> leaveRequestsCollection1) {
        this.leaveRequestsCollection1 = leaveRequestsCollection1;
    }

    @XmlTransient
    public Collection<ChatMessages> getChatMessagesCollection() {
        return chatMessagesCollection;
    }

    public void setChatMessagesCollection(Collection<ChatMessages> chatMessagesCollection) {
        this.chatMessagesCollection = chatMessagesCollection;
    }

    @XmlTransient
    public Collection<ChatMessages> getChatMessagesCollection1() {
        return chatMessagesCollection1;
    }

    public void setChatMessagesCollection1(Collection<ChatMessages> chatMessagesCollection1) {
        this.chatMessagesCollection1 = chatMessagesCollection1;
    }

    @XmlTransient
    public Collection<Workshops> getWorkshopsCollection() {
        return workshopsCollection;
    }

    public void setWorkshopsCollection(Collection<Workshops> workshopsCollection) {
        this.workshopsCollection = workshopsCollection;
    }

    @XmlTransient
    public Collection<StockImports> getStockImportsCollection() {
        return stockImportsCollection;
    }

    public void setStockImportsCollection(Collection<StockImports> stockImportsCollection) {
        this.stockImportsCollection = stockImportsCollection;
    }

    @XmlTransient
    public Collection<CustomCakeRequests> getCustomCakeRequestsCollection() {
        return customCakeRequestsCollection;
    }

    public void setCustomCakeRequestsCollection(Collection<CustomCakeRequests> customCakeRequestsCollection) {
        this.customCakeRequestsCollection = customCakeRequestsCollection;
    }

    public Customers getCustomers() {
        return customers;
    }

    public void setCustomers(Customers customers) {
        this.customers = customers;
    }

    @XmlTransient
    public Collection<WorkSchedules> getWorkSchedulesCollection() {
        return workSchedulesCollection;
    }

    public void setWorkSchedulesCollection(Collection<WorkSchedules> workSchedulesCollection) {
        this.workSchedulesCollection = workSchedulesCollection;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (userID != null ? userID.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Users)) {
            return false;
        }
        Users other = (Users) object;
        if ((this.userID == null && other.userID != null) || (this.userID != null && !this.userID.equals(other.userID))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "com.bakeryshop.entity.Users[ userID=" + userID + " ]";
    }
    
}
