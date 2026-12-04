
package com.profilemanagement.model;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    // Database connection details
    private static final String URL =
            "jdbc:derby://localhost:1527/StudentProfilesDB";

    private static final String USER = "app";
    private static final String PASSWORD = "app";

    // Establish database connection
    public static Connection getConnection() throws SQLException {

        try {
            Class.forName("org.apache.derby.jdbc.ClientDriver");

            return DriverManager.getConnection(
                    URL, USER, PASSWORD
            );

        } catch (ClassNotFoundException e) {
            throw new SQLException(
                    "Derby JDBC Driver not found!", e
            );
        }
    }
}

