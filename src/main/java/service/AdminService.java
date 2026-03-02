package service;

import dao.UserDAO;

public class AdminService {
    private UserDAO userDAO = new UserDAO();

    public void approveVendor(Long id) {
        userDAO.updateStatus(id, "APPROVED");
    }

    public void rejectVendor(Long id) {
        userDAO.updateStatus(id, "REJECTED");
    }
}