package se.iths.fredrik.chatapp.dao;

import se.iths.fredrik.chatapp.model.Message;

import java.util.List;

public interface MessageDAO {
    void saveMessage(Message message);

    List<Message> getMessagesByUserId(int userId);
}
