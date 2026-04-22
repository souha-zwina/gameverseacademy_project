package ma.ac.esi.gameverseacademy.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.Statement;

/**
 * Connexion H2 locale — base de données embarquée, aucune installation requise.
 * Le fichier gameverseacademy.mv.db est créé automatiquement dans le dossier courant.
 */
public class DBUtil {

    private static final String URL  = "jdbc:h2:./gameverseacademy;AUTO_SERVER=TRUE";
    private static final String USER = "sa";
    private static final String PASSWORD = "";

    static {
        try {
            Class.forName("org.h2.Driver");
            initSchema();
        } catch (ClassNotFoundException e) {
            throw new RuntimeException("H2 Driver introuvable", e);
        }
    }

    public static Connection getConnection() {
        try {
            return DriverManager.getConnection(URL, USER, PASSWORD);
        } catch (SQLException e) {
            System.err.println("Erreur connexion H2 : " + e.getMessage());
            e.printStackTrace();
        }
        return null;
    }

    /**
     * Crée les tables si elles n'existent pas et insère les données initiales.
     */
    private static void initSchema() {
        try (Connection conn = DriverManager.getConnection(URL, USER, PASSWORD);
             Statement st = conn.createStatement()) {

            // Table users avec colonne role
            st.execute("""
                CREATE TABLE IF NOT EXISTS users (
                    id       INT AUTO_INCREMENT PRIMARY KEY,
                    email    VARCHAR(255) NOT NULL UNIQUE,
                    password VARCHAR(255) NOT NULL,
                    role     VARCHAR(10)  NOT NULL DEFAULT 'CLIENT'
                )
            """);

            // Table mods avec colonne status
            st.execute("""
                CREATE TABLE IF NOT EXISTS mods (
                    id           INT AUTO_INCREMENT PRIMARY KEY,
                    title        VARCHAR(255) NOT NULL,
                    category     VARCHAR(100),
                    author       VARCHAR(100),
                    description  TEXT,
                    downloads    INT          DEFAULT 0,
                    created_at   TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,
                    developer    VARCHAR(100),
                    publisher    VARCHAR(100),
                    platform     VARCHAR(100),
                    release_date VARCHAR(50),
                    metacritic   INT          DEFAULT 0,
                    status       VARCHAR(10)  NOT NULL DEFAULT 'PENDING'
                )
            """);

            // Compte existant admin par défaut (si pas déjà inséré)
            st.execute("""
                MERGE INTO users (email, password, role)
                KEY(email)
                VALUES ('admin@gameverseacademy.ma', 'admin123', 'ADMIN')
            """);

            // Compte client de démo
            st.execute("""
                MERGE INTO users (email, password, role)
                KEY(email)
                VALUES ('client@gameverseacademy.ma', 'client123', 'CLIENT')
            """);

            System.out.println("✅ Schéma H2 initialisé (tables users & mods).");

        } catch (SQLException e) {
            System.err.println("Erreur init schéma H2 : " + e.getMessage());
            e.printStackTrace();
        }
    }
}
