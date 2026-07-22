package com.shashi.utility;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ResourceBundle;

public class DBUtil {
    public static Connection conn;
    public DBUtil() {
    }

    public static Connection provideConnection() {
    try {
        // 1. Check if an active connection already exists
        if (conn != null && !conn.isClosed() && conn.isValid(2)) {
            return conn;
        }

        // 2. Otherwise, establish a new one
        ResourceBundle rb = ResourceBundle.getBundle("application");
        String driverName = rb.getString("db.driverName");
        String connectionString = rb.getString("db.connectionString");
        String username = rb.getString("db.username");
        String password = "";
        
        try {
            Class.forName(driverName);
        } catch (ClassNotFoundException e) {
            System.out.println("[FATAL] Driver class not found: " + e.getMessage());
        }
        
        conn = DriverManager.getConnection(connectionString, username, password);

    } catch (SQLException e) {
        System.out.println("[FATAL] getConnection() failed: " + e.getClass().getName() + " - " + e.getMessage());
        e.printStackTrace(System.out); // force onto stdout
    }
    return conn;
    }
    
    public static void closeConnection(Connection con) {
    System.out.println(" DEBUG: con try close, isNull=" + (con == null));
    try {
        if (con != null) {
            boolean closed = con.isClosed();
            System.out.println(" DEBUG: con.isClosed()=" + closed);
            if (!closed) {
                con.close();
                System.out.println(" DEBUG: con closed");
            }
        }
    } catch (SQLException e) {
        e.printStackTrace();
        }
    }

    public static void closeConnection(ResultSet rs) {
    System.out.println(" DEBUG: rs try close, isNull=" + (rs == null));
    try {
        if (rs != null) {
            boolean closed = rs.isClosed();
            System.out.println(" DEBUG: rs.isClosed()=" + closed);
            if (!closed) {
                rs.close();
                System.out.println(" DEBUG: rs closed");
            }
        }
    } catch (SQLException e) {
        e.printStackTrace();
        }
    }

    public static void closeConnection(PreparedStatement ps) {
    System.out.println(" DEBUG: ps try close, isNull=" + (ps == null));
    try {
        if (ps != null) {
            boolean closed = ps.isClosed();
            System.out.println(" DEBUG: ps.isClosed()=" + closed);
            if (!closed) {
                ps.close();
                System.out.println(" DEBUG: ps closed");
            }
        }
    } catch (SQLException e) {
        e.printStackTrace();
        }
    }
}