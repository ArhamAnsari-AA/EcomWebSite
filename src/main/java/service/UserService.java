package service;

import dao.UserDAO;
import entity.Role;
import entity.User;

public class UserService {

    private UserDAO userDAO = new UserDAO();

    // ================= REGISTER USER =================
    public boolean registerUser(String name, String email, String password, Role role) {

        User existingUser = userDAO.findByEmail(email);
        if (existingUser != null) {
            return false;   // Email already exists
        }

        User user = new User();
        user.setName(name);
        user.setEmail(email);
        user.setPassword(password);
        user.setRole(role);

        // Vendor approval logic
        if (role == Role.VENDOR) {
            user.setStatus("PENDING");
        } else {
            user.setStatus("APPROVED");
        }

        userDAO.save(user);
        return true;
    }

    // ================= LOGIN =================
    public User login(String email, String password) {

        User user = userDAO.findByEmail(email);

        if (user == null) {
            return null;
        }

        // Password match
        if (!user.getPassword().equals(password)) {
            return null;
        }

        // Vendor approval check
        if (user.getRole() == Role.VENDOR && !"APPROVED".equals(user.getStatus())) {
            return null;   // Not approved yet
        }

        return user;
    }
}