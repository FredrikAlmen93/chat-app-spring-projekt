package se.iths.fredrik.chatapp.repository;


import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import se.iths.fredrik.chatapp.model.User;

@Repository
public interface UserRepository extends JpaRepository<User, Long> {
    @Query("SELECT u " +
            "from User u " +
            "LEFT JOIN FETCH u.messages " +
            "WHERE u.username = :username " +
            "AND u.password = :password")
    User findByUsernameAndPassword(@Param("username") String username,
                                   @Param("password") String password);
}

