CREATE
DATABASE chat_application;
USE
chat_application;
CREATE
USER 'chatter'@'localhost' IDENTIFIED BY 'password123';
GRANT ALL PRIVILEGES ON chat_application.* TO
'chatter'@'localhost';
FLUSH
PRIVILEGES;

CREATE TABLE users
(
    id       BIGINT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(50)        NOT NULL
);

CREATE TABLE messages
(
    id        BIGINT AUTO_INCREMENT PRIMARY KEY,
    text      TEXT NOT NULL,
    timestamp TIMESTAMP default CURRENT_TIMESTAMP,
    user_id   BIGINT,
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
);
CREATE TABLE profiles
(
    id          BIGINT PRIMARY KEY AUTO_INCREMENT,
    user_id     BIGINT UNIQUE NOT NULL,
    profile_pic VARCHAR(255),
    description TEXT,
    FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
);
CREATE TABLE comments
(
    id         BIGINT PRIMARY KEY AUTO_INCREMENT,
    message_id BIGINT   NOT NULL,
    user_id    BIGINT   NOT NULL,
    text       TEXT     NOT NULL,
    timestamp  DATETIME NOT NULL,
    FOREIGN KEY (message_id) REFERENCES messages (id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
);
CREATE TABLE tags
(
    id   BIGINT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) UNIQUE NOT NULL
);
CREATE TABLE message_tags
(
    message_id BIGINT NOT NULL,
    tag_id     BIGINT NOT NULL,
    PRIMARY KEY (message_id, tag_id),
    FOREIGN KEY (message_id) REFERENCES messages (id) ON DELETE CASCADE,
    FOREIGN KEY (tag_id) REFERENCES tags (id) ON DELETE CASCADE
);