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
import java.util.Date;

/**
 *
 * @author ACER
 */
@Entity
@Table(name = "LeaveRequests")
@XmlRootElement
@NamedQueries({
    @NamedQuery(name = "LeaveRequests.findAll", query = "SELECT l FROM LeaveRequests l"),
    @NamedQuery(name = "LeaveRequests.findByLeaveID", query = "SELECT l FROM LeaveRequests l WHERE l.leaveID = :leaveID"),
    @NamedQuery(name = "LeaveRequests.findByStartDate", query = "SELECT l FROM LeaveRequests l WHERE l.startDate = :startDate"),
    @NamedQuery(name = "LeaveRequests.findByEndDate", query = "SELECT l FROM LeaveRequests l WHERE l.endDate = :endDate"),
    @NamedQuery(name = "LeaveRequests.findByReason", query = "SELECT l FROM LeaveRequests l WHERE l.reason = :reason"),
    @NamedQuery(name = "LeaveRequests.findByStatus", query = "SELECT l FROM LeaveRequests l WHERE l.status = :status"),
    @NamedQuery(name = "LeaveRequests.findByCreatedAt", query = "SELECT l FROM LeaveRequests l WHERE l.createdAt = :createdAt")})
public class LeaveRequests implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "LeaveID")
    private Integer leaveID;
    @Basic(optional = false)
    @NotNull
    @Column(name = "StartDate")
    @Temporal(TemporalType.DATE)
    private Date startDate;
    @Basic(optional = false)
    @NotNull
    @Column(name = "EndDate")
    @Temporal(TemporalType.DATE)
    private Date endDate;
    @Size(max = 500)
    @Column(name = "Reason")
    private String reason;
    @Basic(optional = false)
    @NotNull
    @Size(min = 1, max = 30)
    @Column(name = "Status")
    private String status;
    @Basic(optional = false)
    @NotNull
    @Column(name = "CreatedAt")
    @Temporal(TemporalType.TIMESTAMP)
    private Date createdAt;
    @JoinColumn(name = "StaffID", referencedColumnName = "UserID")
    @ManyToOne(optional = false)
    private Users staffID;
    @JoinColumn(name = "ApprovedBy", referencedColumnName = "UserID")
    @ManyToOne
    private Users approvedBy;

    public LeaveRequests() {
    }

    public LeaveRequests(Integer leaveID) {
        this.leaveID = leaveID;
    }

    public LeaveRequests(Integer leaveID, Date startDate, Date endDate, String status, Date createdAt) {
        this.leaveID = leaveID;
        this.startDate = startDate;
        this.endDate = endDate;
        this.status = status;
        this.createdAt = createdAt;
    }

    public Integer getLeaveID() {
        return leaveID;
    }

    public void setLeaveID(Integer leaveID) {
        this.leaveID = leaveID;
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

    public String getReason() {
        return reason;
    }

    public void setReason(String reason) {
        this.reason = reason;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public Date getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Date createdAt) {
        this.createdAt = createdAt;
    }

    public Users getStaffID() {
        return staffID;
    }

    public void setStaffID(Users staffID) {
        this.staffID = staffID;
    }

    public Users getApprovedBy() {
        return approvedBy;
    }

    public void setApprovedBy(Users approvedBy) {
        this.approvedBy = approvedBy;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (leaveID != null ? leaveID.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof LeaveRequests)) {
            return false;
        }
        LeaveRequests other = (LeaveRequests) object;
        if ((this.leaveID == null && other.leaveID != null) || (this.leaveID != null && !this.leaveID.equals(other.leaveID))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "com.bakeryshop.entity.LeaveRequests[ leaveID=" + leaveID + " ]";
    }
    
}
