package se.iths.fredrik.chatapp.dao;

import se.iths.fredrik.chatapp.model.User;

public interface UserDAO {
    User login(String username, String password);

    User register(User user);
}
