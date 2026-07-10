package com.food.DAO;

import com.food.model.Admin;

public interface AdminDAO {

    Admin login(String username, String password);

    Admin getAdmin(int adminId);

    void updateAdmin(Admin admin);

    void changePassword(int adminId, String password);

    Admin getAdminByUsername(String username);

}