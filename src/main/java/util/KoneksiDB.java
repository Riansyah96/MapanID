package util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class KoneksiDB {

    private static final String URL;
    private static final String USER;
    private static final String PASS;

    static {
        // Support Docker environment variables with fallback to local dev defaults
        String dbUrlEnv = System.getenv("DB_URL");
        String dbUserEnv = System.getenv("DB_USER");
        String dbPassEnv = System.getenv("DB_PASS");

        URL = (dbUrlEnv != null && !dbUrlEnv.isBlank())
                ? dbUrlEnv
                : "jdbc:postgresql://localhost:5432/keuangan_pribadi";
        USER = (dbUserEnv != null && !dbUserEnv.isBlank())
                ? dbUserEnv
                : "postgres";
        PASS = (dbPassEnv != null && !dbPassEnv.isBlank())
                ? dbPassEnv
                : "bismillah";

        try {
            Class.forName("org.postgresql.Driver");
        } catch (ClassNotFoundException e) {
            throw new RuntimeException("PostgreSQL Driver tidak ditemukan", e);
        }
    }

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASS);
    }
}
