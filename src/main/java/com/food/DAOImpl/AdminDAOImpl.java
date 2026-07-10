package com.food.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.food.DAO.AdminDAO;
import com.food.model.Admin;
import com.food.utility.DBConnection;

public class AdminDAOImpl implements AdminDAO {

    @Override
    public Admin login(String username, String password) {

        Admin admin = null;

        try {

            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM admin WHERE username=? AND password=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, username);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                admin = new Admin();

                admin.setAdminId(rs.getInt("adminId"));
                admin.setUsername(rs.getString("username"));
                admin.setPassword(rs.getString("password"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return admin;
    }
    
    @Override
    public Admin getAdmin(int adminId) {

        Admin admin = null;

        try {

            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM admin WHERE adminId=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, adminId);

            ResultSet rs = ps.executeQuery();

            if(rs.next()){

                admin = new Admin();

                admin.setAdminId(rs.getInt("adminId"));
                admin.setUsername(rs.getString("username"));
                admin.setPassword(rs.getString("password"));

            }

        } catch(Exception e){
            e.printStackTrace();
        }

        return admin;
    }

    @Override
    public void updateAdmin(Admin admin) {

        try {

            Connection con = DBConnection.getConnection();

            String sql="UPDATE admin SET username=? WHERE adminId=?";

            PreparedStatement ps=con.prepareStatement(sql);

            ps.setString(1, admin.getUsername());
            ps.setInt(2, admin.getAdminId());

            ps.executeUpdate();

        } catch(Exception e){
            e.printStackTrace();
        }
    }
    
    @Override
    public void changePassword(int adminId,String password){

        try{

            Connection con=DBConnection.getConnection();

            String sql="UPDATE admin SET password=? WHERE adminId=?";

            PreparedStatement ps=con.prepareStatement(sql);

            ps.setString(1,password);
            ps.setInt(2,adminId);

            ps.executeUpdate();

        }catch(Exception e){
            e.printStackTrace();
        }
    }
    

    @Override
    public Admin getAdminByUsername(String username){

        Admin admin=null;

        try{

            Connection con=DBConnection.getConnection();

            String sql="SELECT * FROM admin WHERE username=?";

            PreparedStatement ps=con.prepareStatement(sql);

            ps.setString(1,username);

            ResultSet rs=ps.executeQuery();

            if(rs.next()){

                admin=new Admin();

                admin.setAdminId(rs.getInt("adminId"));
                admin.setUsername(rs.getString("username"));
                admin.setPassword(rs.getString("password"));

            }

        }catch(Exception e){
            e.printStackTrace();
        }

        return admin;
    }
	
}