package ma.ac.esi.gameverseacademy.service;

import java.sql.SQLException;
import ma.ac.esi.gameverseacademy.repository.UserRepository;

public class UserService {

    private final UserRepository userRepository = new UserRepository();

    /**
     * Retourne le rôle de l'utilisateur ("ADMIN" ou "CLIENT"),
     * ou null si les credentials sont incorrects.
     */
    public String findRole(String email, String password) throws SQLException {
        return userRepository.findRole(email, password);
    }
}
