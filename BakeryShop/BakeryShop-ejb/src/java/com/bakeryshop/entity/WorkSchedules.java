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
import jakarta.xml.bind.annotation.XmlRootElement;
import java.io.Serializable;
import java.util.Date;

/**
 *
 * @author ACER
 */
@Entity
@Table(name = "WorkSchedules")
@XmlRootElement
@NamedQueries({
    @NamedQuery(name = "WorkSchedules.findAll", query = "SELECT w FROM WorkSchedules w"),
    @NamedQuery(name = "WorkSchedules.findByScheduleID", query = "SELECT w FROM WorkSchedules w WHERE w.scheduleID = :scheduleID"),
    @NamedQuery(name = "WorkSchedules.findByWorkDate", query = "SELECT w FROM WorkSchedules w WHERE w.workDate = :workDate"),
    @NamedQuery(name = "WorkSchedules.findByStartTime", query = "SELECT w FROM WorkSchedules w WHERE w.startTime = :startTime"),
    @NamedQuery(name = "WorkSchedules.findByEndTime", query = "SELECT w FROM WorkSchedules w WHERE w.endTime = :endTime")})
public class WorkSchedules implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "ScheduleID")
    private Integer scheduleID;
    @Basic(optional = false)
    @NotNull
    @Column(name = "WorkDate")
    @Temporal(TemporalType.DATE)
    private Date workDate;
    @Basic(optional = false)
    @NotNull
    @Column(name = "StartTime")
    @Temporal(TemporalType.TIME)
    private Date startTime;
    @Basic(optional = false)
    @NotNull
    @Column(name = "EndTime")
    @Temporal(TemporalType.TIME)
    private Date endTime;
    @JoinColumn(name = "StaffID", referencedColumnName = "UserID")
    @ManyToOne(optional = false)
    private Users staffID;

    public WorkSchedules() {
    }

    public WorkSchedules(Integer scheduleID) {
        this.scheduleID = scheduleID;
    }

    public WorkSchedules(Integer scheduleID, Date workDate, Date startTime, Date endTime) {
        this.scheduleID = scheduleID;
        this.workDate = workDate;
        this.startTime = startTime;
        this.endTime = endTime;
    }

    public Integer getScheduleID() {
        return scheduleID;
    }

    public void setScheduleID(Integer scheduleID) {
        this.scheduleID = scheduleID;
    }

    public Date getWorkDate() {
        return workDate;
    }

    public void setWorkDate(Date workDate) {
        this.workDate = workDate;
    }

    public Date getStartTime() {
        return startTime;
    }

    public void setStartTime(Date startTime) {
        this.startTime = startTime;
    }

    public Date getEndTime() {
        return endTime;
    }

    public void setEndTime(Date endTime) {
        this.endTime = endTime;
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
        hash += (scheduleID != null ? scheduleID.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof WorkSchedules)) {
            return false;
        }
        WorkSchedules other = (WorkSchedules) object;
        if ((this.scheduleID == null && other.scheduleID != null) || (this.scheduleID != null && !this.scheduleID.equals(other.scheduleID))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "com.bakeryshop.entity.WorkSchedules[ scheduleID=" + scheduleID + " ]";
    }
    
}
