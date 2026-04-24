DROP TABLE IF EXISTS betting_info;
DROP TABLE IF EXISTS games;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS playground_history;

CREATE TABLE users (
    id INT PRIMARY KEY,
    name VARCHAR(255)
);

CREATE TABLE games (
    id INT PRIMARY KEY,
    title VARCHAR(255),
    rtp INT
);

CREATE TABLE betting_info (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    game_id INT,
    bet_amount DECIMAL(10,2),
    win_amount DECIMAL(10,2)
);

CREATE TABLE playground_history (
    recno INT PRIMARY KEY AUTO_INCREMENT,
    game_id VARCHAR(6),
    generated_array TEXT,
    input_number INT,
    multiplicator CHAR(1),
    total_win_amount DECIMAL(10,2)
);