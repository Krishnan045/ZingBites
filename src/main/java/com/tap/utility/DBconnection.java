package com.tap.utility;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBconnection {

    private static Connection connection;

    public static Connection getConnection() {

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            connection = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/tapfoods",
                "root",
                "1234"
            );

        } catch (Exception e) {
            e.printStackTrace();
        }

        return connection;
    }
}