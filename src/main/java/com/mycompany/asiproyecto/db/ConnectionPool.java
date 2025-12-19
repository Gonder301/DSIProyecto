package com.mycompany.asiproyecto.db;

import com.zaxxer.hikari.HikariConfig;
import com.zaxxer.hikari.HikariDataSource;
import java.sql.Connection;
import java.sql.SQLException;
import java.io.InputStream;
import java.util.Properties;

public class ConnectionPool {
    private static HikariConfig config = new HikariConfig();
    private static HikariDataSource ds;

    static {
        String host;
        String port;
        String database;
        String user;
        String password;
        String url;

        Properties props = new Properties();
        try (InputStream input = ConnectionPool.class.getClassLoader().getResourceAsStream("config.properties")) {
            if (input != null) {
                props.load(input);
            } else {
                System.err.println("No se encontró el archivo config.properties");
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }

        // AWS RDS MARIADB
        host = props.getProperty("db.host");
        port = props.getProperty("db.port");
        database = props.getProperty("db.name");
        user = props.getProperty("db.user");
        password = props.getProperty("db.password");
        url = "jdbc:mariadb://" + host + ":" + port + "/" + database;

        config.setJdbcUrl(url);
        config.setUsername(user);
        config.setPassword(password);

        // --- Connection Pool Configuration ---
        config.setMaximumPoolSize(10);
        config.setMinimumIdle(5);
        config.setIdleTimeout(300000);
        config.setConnectionTimeout(30000);

        // Optimizaciones recomendadas para MariaDB/MySQL
        config.addDataSourceProperty("cachePrepStmts", "true");
        config.addDataSourceProperty("prepStmtCacheSize", "250");
        config.addDataSourceProperty("prepStmtCacheSqlLimit", "2048");

        // Se crea el DataSource con la configuración
        ds = new HikariDataSource(config);
        System.out.println("¡Pool de conexiones HikariCP inicializado");

        // Se asegura que se cierre el ConnectionPool cuando se cierra el programa
        Runtime.getRuntime().addShutdownHook(new Thread(() -> {
            System.out.println("Cerrando ConnectionPool...");
            ConnectionPool.closePool();
        }));
    }

    private ConnectionPool() {
    }

    public static Connection getConnection() throws SQLException {
        return ds.getConnection();
    }

    public static void closePool() {
        if (ds != null) {
            ds.close();
            System.out.println("Pool de conexiones HikariCP cerrado.");
        }
    }
}