package com.food.DAO;

import java.util.List;
import com.food.model.Address;

public interface AddressDAO {

    // Add new address
    int addAddress(Address address);

    // Get address by AddressID
    Address getAddress(int addressID);

    // Get all addresses of a user
    List<Address> getAddressesByUserID(int userID);

    // Update address
    void updateAddress(Address address);

    // Delete address
    void deleteAddress(int addressID);

}