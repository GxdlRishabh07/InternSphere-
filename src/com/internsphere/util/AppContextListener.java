package com.internsphere.util;

import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;
import java.sql.Driver;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Enumeration;
import java.util.logging.Logger;

/**
 * Application lifecycle listener.
 * Fixes the JDBC driver memory leak by deregistering the MySQL driver
 * when the web application is stopped or undeployed.
 */
@WebListener
public class AppContextListener implements ServletContextListener {

    private static final Logger LOG = Logger.getLogger(AppContextListener.class.getName());

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        LOG.info("InternSphere application starting up...");
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        LOG.info("InternSphere application shutting down — deregistering JDBC drivers...");

        // Deregister all JDBC drivers registered by this webapp's class loader
        Enumeration<Driver> drivers = DriverManager.getDrivers();
        while (drivers.hasMoreElements()) {
            Driver driver = drivers.nextElement();
            if (driver.getClass().getClassLoader() == getClass().getClassLoader()) {
                try {
                    DriverManager.deregisterDriver(driver);
                    LOG.info("Deregistered JDBC driver: " + driver);
                } catch (SQLException e) {
                    LOG.warning("Failed to deregister JDBC driver: " + driver + " - " + e.getMessage());
                }
            }
        }

        // Interrupt the MySQL connection cleanup thread to prevent memory leak
        try {
            com.mysql.cj.jdbc.AbandonedConnectionCleanupThread.checkedShutdown();
            LOG.info("MySQL AbandonedConnectionCleanupThread shut down cleanly.");
        } catch (Exception e) {
            LOG.warning("Could not shut down MySQL cleanup thread: " + e.getMessage());
        }

        LOG.info("InternSphere shutdown complete.");
    }
}
