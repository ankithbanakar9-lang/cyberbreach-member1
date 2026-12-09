package com.cyberbreach.config;

import java.sql.Connection;

public class DBConnectionTest {
    public static void main(String[] args) {
        try (Connection connection = DBConnection.getConnection()) {
            if (connection != null) {
                System.out.println("JDBC CONNECTION SUCCESSFUL!");
                System.out.println("CyberBreach database connected!");
            }
        } catch (Exception e) {
            System.out.println("JDBC CONNECTION FAILED!");
            e.printStackTrace();
        }
    }
}
