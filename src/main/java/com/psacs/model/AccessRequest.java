package com.psacs.model;

import java.sql.Timestamp;

public class AccessRequest {
    private int requestId;
    private int fileId;
    private int userId;
    private String accessType;
    private String status; // PENDING, APPROVED, REJECTED
    private String grantedKey;
    private Timestamp requestDate;

    // UI Fields
    private String filename;
    private String username;

    public AccessRequest() {}

    public int getRequestId() { return requestId; }
    public void setRequestId(int requestId) { this.requestId = requestId; }

    public int getFileId() { return fileId; }
    public void setFileId(int fileId) { this.fileId = fileId; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public String getAccessType() { return accessType; }
    public void setAccessType(String accessType) { this.accessType = accessType; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getGrantedKey() { return grantedKey; }
    public void setGrantedKey(String grantedKey) { this.grantedKey = grantedKey; }

    public Timestamp getRequestDate() { return requestDate; }
    public void setRequestDate(Timestamp requestDate) { this.requestDate = requestDate; }

    public String getFilename() { return filename; }
    public void setFilename(String filename) { this.filename = filename; }

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }
}
