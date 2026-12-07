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
@Table(name = "Workshops")
@XmlRootElement
@NamedQueries({
    @NamedQuery(name = "Workshops.findAll", query = "SELECT w FROM Workshops w"),
    @NamedQuery(name = "Workshops.findByWorkshopID", query = "SELECT w FROM Workshops w WHERE w.workshopID = :workshopID"),
    @NamedQuery(name = "Workshops.findByWorkshopName", query = "SELECT w FROM Workshops w WHERE w.workshopName = :workshopName"),
    @NamedQuery(name = "Workshops.findByDescription", query = "SELECT w FROM Workshops w WHERE w.description = :description"),
    @NamedQuery(name = "Workshops.findByLocation", query = "SELECT w FROM Workshops w WHERE w.location = :location"),
    @NamedQuery(name = "Workshops.findByStartDate", query = "SELECT w FROM Workshops w WHERE w.startDate = :startDate"),
    @NamedQuery(name = "Workshops.findByEndDate", query = "SELECT w FROM Workshops w WHERE w.endDate = :endDate"),
    @NamedQuery(name = "Workshops.findByFee", query = "SELECT w FROM Workshops w WHERE w.fee = :fee"),
    @NamedQuery(name = "Workshops.findByMaxParticipants", query = "SELECT w FROM Workshops w WHERE w.maxParticipants = :maxParticipants"),
    @NamedQuery(name = "Workshops.findByStatus", query = "SELECT w FROM Workshops w WHERE w.status = :status")})
public class Workshops implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "WorkshopID")
    private Integer workshopID;
    @Basic(optional = false)
    @NotNull
    @Size(min = 1, max = 150)
    @Column(name = "WorkshopName")
    private String workshopName;
    @Size(max = 2147483647)
    @Column(name = "Description")
    private String description;
    @Size(max = 255)
    @Column(name = "Location")
    private String location;
    @Basic(optional = false)
    @NotNull
    @Column(name = "StartDate")
    @Temporal(TemporalType.TIMESTAMP)
    private Date startDate;
    @Column(name = "EndDate")
    @Temporal(TemporalType.TIMESTAMP)
    private Date endDate;
    // @Max(value=?)  @Min(value=?)//if you know range of your decimal fields consider using these annotations to enforce field validation
    @Basic(optional = false)
    @NotNull
    @Column(name = "Fee")
    private BigDecimal fee;
    @Column(name = "MaxParticipants")
    private Integer maxParticipants;
    @Basic(optional = false)
    @NotNull
    @Size(min = 1, max = 30)
    @Column(name = "Status")
    private String status;
    @OneToMany(cascade = CascadeType.ALL, mappedBy = "workshopID")
    private Collection<WorkshopRegistrations> workshopRegistrationsCollection;
    @JoinColumn(name = "StaffID", referencedColumnName = "UserID")
    @ManyToOne
    private Users staffID;

    public Workshops() {
    }

    public Workshops(Integer workshopID) {
        this.workshopID = workshopID;
    }

    public Workshops(Integer workshopID, String workshopName, Date startDate, BigDecimal fee, String status) {
        this.workshopID = workshopID;
        this.workshopName = workshopName;
        this.startDate = startDate;
        this.fee = fee;
        this.status = status;
    }

    public Integer getWorkshopID() {
        return workshopID;
    }

    public void setWorkshopID(Integer workshopID) {
        this.workshopID = workshopID;
    }

    public String getWorkshopName() {
        return workshopName;
    }

    public void setWorkshopName(String workshopName) {
        this.workshopName = workshopName;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getLocation() {
        return location;
    }

    public void setLocation(String location) {
        this.location = location;
    }

    public Date getStartDate() {
        return startDate;
    }

    public void setStartDate(Date startDate) {
        this.startDate = startDate;
    }

    public Date getEndDate() {
        return endDate;
    }

    public void setEndDate(Date endDate) {
        this.endDate = endDate;
    }

    public BigDecimal getFee() {
        return fee;
    }

    public void setFee(BigDecimal fee) {
        this.fee = fee;
    }

    public Integer getMaxParticipants() {
        return maxParticipants;
    }

    public void setMaxParticipants(Integer maxParticipants) {
        this.maxParticipants = maxParticipants;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    @XmlTransient
    public Collection<WorkshopRegistrations> getWorkshopRegistrationsCollection() {
        return workshopRegistrationsCollection;
    }

    public void setWorkshopRegistrationsCollection(Collection<WorkshopRegistrations> workshopRegistrationsCollection) {
        this.workshopRegistrationsCollection = workshopRegistrationsCollection;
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
        hash += (workshopID != null ? workshopID.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Workshops)) {
            return false;
        }
        Workshops other = (Workshops) object;
        if ((this.workshopID == null && other.workshopID != null) || (this.workshopID != null && !this.workshopID.equals(other.workshopID))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "com.bakeryshop.entity.Workshops[ workshopID=" + workshopID + " ]";
    }
    
}
