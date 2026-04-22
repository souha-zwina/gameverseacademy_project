package ma.ac.esi.gameverseacademy.repository;

import ma.ac.esi.gameverseacademy.model.Mod;
import ma.ac.esi.gameverseacademy.util.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ModRepository {

    private static final String COLS =
        "id, title, category, author, description, downloads, " +
        "created_at, developer, publisher, platform, release_date, metacritic, status";

    private Mod fromResultSet(ResultSet rs) throws SQLException {
        return new Mod(
            rs.getInt("id"),
            rs.getString("title"),
            rs.getString("category"),
            rs.getString("author"),
            rs.getString("description"),
            rs.getInt("downloads"),
            rs.getTimestamp("created_at"),
            rs.getString("developer"),
            rs.getString("publisher"),
            rs.getString("platform"),
            rs.getString("release_date"),
            rs.getInt("metacritic"),
            rs.getString("status")
        );
    }

    /** Retourne tous les mods approuvés (pour les clients). */
    public List<Mod> getApprovedMods() {
        return getModsByStatus("APPROVED");
    }

    /** Retourne tous les mods (toutes statuts — pour l'admin). */
    public List<Mod> getAllMods() {
        List<Mod> mods = new ArrayList<>();
        String sql = "SELECT " + COLS + " FROM mods ORDER BY id ASC";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) mods.add(fromResultSet(rs));
        } catch (SQLException e) {
            System.err.println("Erreur getAllMods : " + e.getMessage());
        }
        return mods;
    }

    private List<Mod> getModsByStatus(String status) {
        List<Mod> mods = new ArrayList<>();
        String sql = "SELECT " + COLS + " FROM mods WHERE status = ? ORDER BY id ASC";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, status);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) mods.add(fromResultSet(rs));
            }
        } catch (SQLException e) {
            System.err.println("Erreur getModsByStatus : " + e.getMessage());
        }
        return mods;
    }

    /** Insère un nouveau mod avec status PENDING. */
    public boolean insertMod(Mod mod) {
        String sql = "INSERT INTO mods (title, category, author, description, status) " +
                     "VALUES (?, ?, ?, ?, 'PENDING')";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, mod.getTitle());
            stmt.setString(2, mod.getCategory());
            stmt.setString(3, mod.getAuthor());
            stmt.setString(4, mod.getDescription());
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /** Approuve un mod (passage PENDING → APPROVED). */
    public boolean approveMod(int modId) {
        String sql = "UPDATE mods SET status = 'APPROVED' WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, modId);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /** Rejette / supprime un mod. */
    public boolean rejectMod(int modId) {
        String sql = "DELETE FROM mods WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, modId);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
