package se.iths.fredrik.chatapp.service;

import org.springframework.stereotype.Service;
import se.iths.fredrik.chatapp.model.Message;
import se.iths.fredrik.chatapp.repository.MessageRepository;

import java.util.List;

@Service
public class MessageService {

    private final MessageRepository repo;

    public MessageService(MessageRepository repo) {
        this.repo = repo;
    }

    public void save(Message message) {
        repo.save(message);
    }

    public List<Message> getMessages(Long userId) {
        return repo.findByUserId(userId);
    }
}

