CREATE TABLE users (
id SERIAL PRIMARY KEY,
username VARCHAR(50) UNIQUE NOT NULL,
password VARCHAR(255) NOT NULL, -- Stored as SHA-256 hashed values
role VARCHAR(20) NOT NULL CHECK (role IN ('ADMIN', 'USER')),
email VARCHAR(100) UNIQUE NOT NULL,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);-- 2. Create Greetings Table
CREATE TABLE greetings (
id SERIAL PRIMARY KEY,
message VARCHAR(255) NOT NULL,
image_path VARCHAR(255), -- Stores server path of uploaded image
created_by INT REFERENCES users(id) ON DELETE SET NULL,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);-- Insert Default Admin and User for Testing-- Password for both: "password123" (SHA-256 hashed below)-- SHA-256 for "password123": 

INSERT INTO users (username, password, role, email) VALUES
('Aman', 'ee286ba3370879a600b35ef67cf90c68d88e01e3fbf6181d50987cc6450d279c', 
'ADMIN', 'aman@gmail.com'),
('user', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', 
'USER', 'user@greetapp.com');

SELECT username, password, role
FROM users;

SELECT username, password
FROM users
WHERE username='yash';