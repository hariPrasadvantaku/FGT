package com.dao.implementation;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.dao.UserDAO;
import com.db.DBConnection;
import com.pojo.User;

public class UserImp implements UserDAO{
	private Connection conn;
	public UserImp(){
		conn = DBConnection.getConnection();
	}
	@Override
	public void register(User user) {
		String query = "Insert into users(name,email,password,phone) values (?,?,?,?)";
		try {
			PreparedStatement ps = conn.prepareStatement(query);
			ps.setString(1,user.getName());
			ps.setString(2, user.getEmail());
			ps.setString(3, user.getPassword());
			ps.setString(4, user.getPhone());
			int rows = ps.executeUpdate();
			if(rows>0) {
				System.out.println("Registered Successfully ");
			}
			else {
				System.out.println("Something went wrong");
			}
		}
		catch(Exception e) {
			e.printStackTrace();
		}
	}

	@Override
	public User login(String email, String password) {
		String query = "Select * from users where email = ? and password = ?";
		User user = null;
		try {
			PreparedStatement ps = conn.prepareStatement(query);
			ps.setString(1,email);
			ps.setString(2, password);
			ResultSet rs = ps.executeQuery();
			if(rs.next()) {
				user = new User();
				user.setUserId(rs.getInt("user_id"));
				user.setName(rs.getString("name"));
				user.setEmail(rs.getString("email"));
				user.setPassword(rs.getString("password"));
				user.setPhone(rs.getString("phone"));
			}
			else {
				System.out.println("Invalid email or password");
			}
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return user;
	}
	@Override
	public boolean emailExists(String email) {
		String query = "Select * from users where email = ?";
		try {
			PreparedStatement ps = conn.prepareStatement(query);
			ps.setString(1, email);
			ResultSet rs = ps.executeQuery();
			return rs.next();
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return false;
		
	}
	
	
}
