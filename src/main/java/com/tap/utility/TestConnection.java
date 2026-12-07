
package com.tap.utility;

import java.sql.Connection;

public class TestConnection {

    public static void main(String[] args) {

        try {
            Connection connection = DBconnection.getConnection();

            if (connection != null) {

                System.out.println("Database Connected Successfully!");

                System.out.println(
                    "Database Name: " + connection.getCatalog()
                );

                connection.close();

            } else {

                System.out.println("Database Connection Failed!");
            }

        } catch (Exception e) {

            e.printStackTrace();
        }
    }
}