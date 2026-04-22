package ma.ac.esi.gameverseacademy.repository;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import ma.ac.esi.gameverseacademy.util.DBUtil;

public class UserRepository {

    /**
     * Retourne le rôle ("ADMIN" ou "CLIENT") si les credentials sont corrects,
     * ou null si l'utilisateur n'existe pas.
     */
    public String findRole(String email, String password) throws SQLException {
        String sql = "SELECT role FROM users WHERE email = ? AND password = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, email);
            stmt.setString(2, password);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getString("role");
                }
            }
        }
        return null;
    }
}
