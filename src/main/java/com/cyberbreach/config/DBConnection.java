
package com.cyberbreach.config;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    private static final String URL =
                System.getenv("CYBERBREACH_DB_URL");

                    private static final String USER =
                                System.getenv("CYBERBREACH_DB_USER");

                                    private static final String PASSWORD =
                                                System.getenv("CYBERBREACH_DB_PASSWORD");

                                                    public static Connection getConnection() throws SQLException {

                                                            if (URL == null || USER == null || PASSWORD == null) {
                                                                        throw new SQLException(
                                                                                        "Database environment variables are not configured."
                                                                                                    );
                                                                                                            }

                                                                                                                    try {
                                                                                                                        Class.forName("org.mariadb.jdbc.Driver");
                                                                                                                        } catch (ClassNotFoundException e) {
                                                                                                                            throw new SQLException("MariaDB JDBC driver not found.", e);
                                                                                                                            }

                                                                                                                            return DriverManager.getConnection(URL, USER, PASSWORD);
                                                                                                                        }
                                                                                                                        }
