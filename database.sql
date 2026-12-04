CREATE TABLE Profile (
    studentID VARCHAR(20) PRIMARY KEY,
    studentname VARCHAR(100) NOT NULL,
    programme VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    hobbies VARCHAR(255),
    introduction VARCHAR(500)
);

INSERT INTO Profile VALUES
('2025124107', 'MUHAMMAD IZZAT HAKIMI BIN KHAIRUDIN', 'CDCS240', '2025124107@student.uitm.edu.my', 'Travel', 'i love exploring something new');