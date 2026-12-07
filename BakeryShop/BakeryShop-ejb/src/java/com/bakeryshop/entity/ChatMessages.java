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
@Table(name = "ChatMessages")
@XmlRootElement
@NamedQueries({
    @NamedQuery(name = "ChatMessages.findAll", query = "SELECT c FROM ChatMessages c"),
    @NamedQuery(name = "ChatMessages.findByMessageID", query = "SELECT c FROM ChatMessages c WHERE c.messageID = :messageID"),
    @NamedQuery(name = "ChatMessages.findByConversationID", query = "SELECT c FROM ChatMessages c WHERE c.conversationID = :conversationID"),
    @NamedQuery(name = "ChatMessages.findByChatType", query = "SELECT c FROM ChatMessages c WHERE c.chatType = :chatType"),
    @NamedQuery(name = "ChatMessages.findBySenderType", query = "SELECT c FROM ChatMessages c WHERE c.senderType = :senderType"),
    @NamedQuery(name = "ChatMessages.findByMessageContent", query = "SELECT c FROM ChatMessages c WHERE c.messageContent = :messageContent"),
    @NamedQuery(name = "ChatMessages.findBySentAt", query = "SELECT c FROM ChatMessages c WHERE c.sentAt = :sentAt")})
public class ChatMessages implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "MessageID")
    private Integer messageID;
    @Basic(optional = false)
    @NotNull
    @Column(name = "ConversationID")
    private int conversationID;
    @Basic(optional = false)
    @NotNull
    @Size(min = 1, max = 20)
    @Column(name = "ChatType")
    private String chatType;
    @Basic(optional = false)
    @NotNull
    @Size(min = 1, max = 20)
    @Column(name = "SenderType")
    private String senderType;
    @Basic(optional = false)
    @NotNull
    @Size(min = 1, max = 2147483647)
    @Column(name = "MessageContent")
    private String messageContent;
    @Basic(optional = false)
    @NotNull
    @Column(name = "SentAt")
    @Temporal(TemporalType.TIMESTAMP)
    private Date sentAt;
    @JoinColumn(name = "CustomerID", referencedColumnName = "CustomerID")
    @ManyToOne(optional = false)
    private Customers customerID;
    @JoinColumn(name = "StaffID", referencedColumnName = "UserID")
    @ManyToOne
    private Users staffID;
    @JoinColumn(name = "SenderUserID", referencedColumnName = "UserID")
    @ManyToOne
    private Users senderUserID;

    public ChatMessages() {
    }

    public ChatMessages(Integer messageID) {
        this.messageID = messageID;
    }

    public ChatMessages(Integer messageID, int conversationID, String chatType, String senderType, String messageContent, Date sentAt) {
        this.messageID = messageID;
        this.conversationID = conversationID;
        this.chatType = chatType;
        this.senderType = senderType;
        this.messageContent = messageContent;
        this.sentAt = sentAt;
    }

    public Integer getMessageID() {
        return messageID;
    }

    public void setMessageID(Integer messageID) {
        this.messageID = messageID;
    }

    public int getConversationID() {
        return conversationID;
    }

    public void setConversationID(int conversationID) {
        this.conversationID = conversationID;
    }

    public String getChatType() {
        return chatType;
    }

    public void setChatType(String chatType) {
        this.chatType = chatType;
    }

    public String getSenderType() {
        return senderType;
    }

    public void setSenderType(String senderType) {
        this.senderType = senderType;
    }

    public String getMessageContent() {
        return messageContent;
    }

    public void setMessageContent(String messageContent) {
        this.messageContent = messageContent;
    }

    public Date getSentAt() {
        return sentAt;
    }

    public void setSentAt(Date sentAt) {
        this.sentAt = sentAt;
    }

    public Customers getCustomerID() {
        return customerID;
    }

    public void setCustomerID(Customers customerID) {
        this.customerID = customerID;
    }

    public Users getStaffID() {
        return staffID;
    }

    public void setStaffID(Users staffID) {
        this.staffID = staffID;
    }

    public Users getSenderUserID() {
        return senderUserID;
    }

    public void setSenderUserID(Users senderUserID) {
        this.senderUserID = senderUserID;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (messageID != null ? messageID.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof ChatMessages)) {
            return false;
        }
        ChatMessages other = (ChatMessages) object;
        if ((this.messageID == null && other.messageID != null) || (this.messageID != null && !this.messageID.equals(other.messageID))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "com.bakeryshop.entity.ChatMessages[ messageID=" + messageID + " ]";
    }
    
}
