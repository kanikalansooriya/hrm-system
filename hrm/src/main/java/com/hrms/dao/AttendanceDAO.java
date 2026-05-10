package com.hrms.dao;

import com.hrms.model.Attendance;
import com.hrms.utils.DBConnection;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class AttendanceDAO {

    public List<Attendance> getAttendanceByDate(Date date) {
        List<Attendance> list = new ArrayList<>();
        // Fetch all employees and join with attendance for a specific date
        // If no attendance record exists, it will be null (handled in logic below)
        String sql = "SELECT e.id as emp_id, e.name as emp_name, a.id as att_id, a.status " +
                     "FROM employees e " +
                     "LEFT JOIN attendance a ON e.id = a.employee_id AND a.record_date = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setDate(1, date);
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    Attendance att = new Attendance();
                    att.setEmployeeId(rs.getInt("emp_id"));
                    att.setEmployeeName(rs.getString("emp_name"));
                    att.setRecordDate(date);
                    
                    int attId = rs.getInt("att_id");
                    if (attId > 0) {
                        att.setId(attId);
                        att.setStatus(rs.getString("status"));
                    } else {
                        att.setStatus("Not Marked");
                    }
                    list.add(att);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public void markAttendance(int employeeId, Date date, String status) {
        String sql = "INSERT INTO attendance (employee_id, record_date, status) VALUES (?, ?, ?) " +
                     "ON DUPLICATE KEY UPDATE status = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, employeeId);
            pstmt.setDate(2, date);
            pstmt.setString(3, status);
            pstmt.setString(4, status);
            
            pstmt.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
