package com.food.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.food.DAO.AddressDAO;
import com.food.model.Address;
import com.food.utility.DBConnection;

public class AddressDAOImpl implements AddressDAO {

    private static final String INSERT_QUERY =
            "INSERT INTO address(UserID, FullName, Mobile, AddressType, HouseNo, Area,Landmark, City, State, Pincode) VALUES(?,?,?,?,?,?,?,?,?,?)";

    private static final String SELECT_QUERY =
            "SELECT * FROM address WHERE AddressID=?";

    private static final String SELECT_BY_USER_QUERY =
            "SELECT * FROM address WHERE UserID=?";

    private static final String UPDATE_QUERY =
    		"UPDATE address SET FullName=?,Mobile=?,AddressType=?,HouseNo=?,Area=?,Landmark=?,City=?,State=?,Pincode=? WHERE AddressID=?";

    private static final String DELETE_QUERY =
            "DELETE FROM address WHERE AddressID=?";

    @Override
    public int addAddress(Address address) {

        int addressID = 0;

        Connection connection = DBConnection.getConnection();

        try {

            PreparedStatement pstmt = connection.prepareStatement(
                    INSERT_QUERY,
                    PreparedStatement.RETURN_GENERATED_KEYS);

            pstmt.setInt(1,address.getUserID());
            pstmt.setString(2,address.getFullName());
            pstmt.setString(3,address.getMobile());
            pstmt.setString(4,address.getAddressType());
            pstmt.setString(5,address.getHouseNo());
            pstmt.setString(6,address.getArea());
            pstmt.setString(7,address.getLandmark());
            pstmt.setString(8,address.getCity());
            pstmt.setString(9,address.getState());
            pstmt.setString(10,address.getPincode());

            pstmt.executeUpdate();

            ResultSet rs = pstmt.getGeneratedKeys();

            if(rs.next()) {
                addressID = rs.getInt(1);
            }

        }
        catch(SQLException e) {
            e.printStackTrace();
        }

        return addressID;
    }

    @Override
    public Address getAddress(int addressID) {

        Address address = null;

        Connection connection = DBConnection.getConnection();

        try {

            PreparedStatement pstmt = connection.prepareStatement(SELECT_QUERY);

            pstmt.setInt(1, addressID);

            ResultSet res = pstmt.executeQuery();

            if(res.next()) {

                address = new Address();

                address.setAddressID(res.getInt("AddressID"));
                address.setUserID(res.getInt("UserID"));
                address.setFullName(res.getString("FullName"));
                address.setMobile(res.getString("Mobile"));
                address.setAddressType(res.getString("AddressType"));
                address.setHouseNo(res.getString("HouseNo"));
                address.setArea(res.getString("Area"));
                address.setLandmark(res.getString("Landmark"));
                address.setCity(res.getString("City"));
                address.setState(res.getString("State"));
                address.setPincode(res.getString("Pincode"));
               
            }

        }
        catch(SQLException e) {
            e.printStackTrace();
        }

        return address;
    }

    @Override
    public List<Address> getAddressesByUserID(int userID) {

        List<Address> list = new ArrayList<>();

        Connection connection = DBConnection.getConnection();

        try {

            PreparedStatement pstmt =
                    connection.prepareStatement(SELECT_BY_USER_QUERY);

            pstmt.setInt(1, userID);

            ResultSet res = pstmt.executeQuery();

            while(res.next()) {

                Address address = new Address();

                address.setAddressID(res.getInt("AddressID"));
                address.setUserID(res.getInt("UserID"));
                address.setFullName(res.getString("FullName"));
                address.setMobile(res.getString("Mobile"));
                address.setAddressType(res.getString("AddressType"));
                address.setHouseNo(res.getString("HouseNo"));
                address.setArea(res.getString("Area"));
                address.setLandmark(res.getString("Landmark"));
                address.setCity(res.getString("City"));
                address.setState(res.getString("State"));
                address.setPincode(res.getString("Pincode"));
               
                list.add(address);
            }

        }
        catch(SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    @Override
    public void updateAddress(Address address) {

        Connection connection = DBConnection.getConnection();

        try {

            PreparedStatement pstmt = connection.prepareStatement(UPDATE_QUERY);

            pstmt.setString(1, address.getFullName());
            pstmt.setString(2, address.getMobile());
            pstmt.setString(3, address.getAddressType());
            pstmt.setString(4, address.getHouseNo());
            pstmt.setString(5, address.getArea());
            pstmt.setString(6, address.getLandmark());
            pstmt.setString(7, address.getCity());
            pstmt.setString(8, address.getState());
            pstmt.setString(9, address.getPincode());
            pstmt.setInt(10, address.getAddressID());

            int i = pstmt.executeUpdate();

            System.out.println(i + " Address Updated");

        }
        catch(SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void deleteAddress(int addressID) {

        Connection connection = DBConnection.getConnection();

        try {

            PreparedStatement pstmt = connection.prepareStatement(DELETE_QUERY);

            pstmt.setInt(1, addressID);

            int i = pstmt.executeUpdate();

            System.out.println(i + " Address Deleted");

        }
        catch(SQLException e) {
            e.printStackTrace();
        }

    }

}