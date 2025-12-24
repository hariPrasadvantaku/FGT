package com.dao;

import com.pojo.User;

public interface UserDAO {
	void register(User user);
	User login(String email,String password);
	boolean emailExists(String email);

}
