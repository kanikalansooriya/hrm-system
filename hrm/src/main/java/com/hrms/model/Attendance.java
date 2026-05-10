package com.hrms.model;

import java.sql.Date;

public class Attendance {
    private int id;
    private int employeeId;
    private String employeeName;
    private Date recordDate;
    private String status;

    public Attendance() {}

    public Attendance(int id, int employeeId, String employeeName, Date recordDate, String status) {
        this.id = id;
        this.employeeId = employeeId;
        this.employeeName = employeeName;
        this.recordDate = recordDate;
        this.status = status;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getEmployeeId() { return employeeId; }
    public void setEmployeeId(int employeeId) { this.employeeId = employeeId; }

    public String getEmployeeName() { return employeeName; }
    public void setEmployeeName(String employeeName) { this.employeeName = employeeName; }

    public Date getRecordDate() { return recordDate; }
    public void setRecordDate(Date recordDate) { this.recordDate = recordDate; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}
