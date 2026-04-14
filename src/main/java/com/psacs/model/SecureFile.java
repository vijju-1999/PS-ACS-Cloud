package com.psacs.model;

import java.sql.Timestamp;

public class SecureFile {
    private int fileId;
    private String filename;
    private int ownerId;
    private String encryptedContent;
    private String encryptionKey;
    private String accessPolicy;
    private String fileHash;
    private Timestamp uploadDate;

    // Additional fields for UI display
    private String ownerName;

    public SecureFile() {}

    public int getFileId() { return fileId; }
    public void setFileId(int fileId) { this.fileId = fileId; }

    public String getFilename() { return filename; }
    public void setFilename(String filename) { this.filename = filename; }

    public int getOwnerId() { return ownerId; }
    public void setOwnerId(int ownerId) { this.ownerId = ownerId; }

    public String getEncryptedContent() { return encryptedContent; }
    public void setEncryptedContent(String encryptedContent) { this.encryptedContent = encryptedContent; }

    public String getEncryptionKey() { return encryptionKey; }
    public void setEncryptionKey(String encryptionKey) { this.encryptionKey = encryptionKey; }

    public String getAccessPolicy() { return accessPolicy; }
    public void setAccessPolicy(String accessPolicy) { this.accessPolicy = accessPolicy; }

    public String getFileHash() { return fileHash; }
    public void setFileHash(String fileHash) { this.fileHash = fileHash; }

    public Timestamp getUploadDate() { return uploadDate; }
    public void setUploadDate(Timestamp uploadDate) { this.uploadDate = uploadDate; }

    public String getOwnerName() { return ownerName; }
    public void setOwnerName(String ownerName) { this.ownerName = ownerName; }
}
