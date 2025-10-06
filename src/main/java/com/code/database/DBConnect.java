 package com.code.database;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnect {
    private static final String URL = "jdbc:mysql://localhost:3306/sanskrita_db";
    private static final String USER = "root";
    private static final String PASSWORD = "admin123";
    private static final String DRIVER = "com.mysql.cj.jdbc.Driver";

    public static Connection getConnect() {
        try {
            Class.forName(DRIVER);
            return DriverManager.getConnection(URL, USER, PASSWORD);
        } catch (ClassNotFoundException e) {
            System.err.println("Driver not found: " + e.getMessage());
        } catch (SQLException e) {
            System.err.println("DB connection failed: " + e.getMessage());
        }
        return null;
    }
}
