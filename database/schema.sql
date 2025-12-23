-- 1. Buat database
CREATE DATABASE shopeefood_modul CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE shopeefood_modul;

-- 2. Tabel users
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150),
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    token VARCHAR(255) DEFAULT NULL,
    role ENUM('user', 'admin') DEFAULT 'user',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3. Tabel restaurants
CREATE TABLE restaurants (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150),
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 4. Tabel foods (produk)
CREATE TABLE foods (
    id INT AUTO_INCREMENT PRIMARY KEY,
    restaurant_id INT NULL,
    name VARCHAR(150),
    description TEXT,
    price INT,
    image VARCHAR(255) DEFAULT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (restaurant_id) REFERENCES restaurants (id) ON DELETE SET NULL
);

-- 5. Tabel orders
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    total INT,
    status VARCHAR(50) DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
);

-- 6. Tabel order_items
CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    food_id INT,
    qty INT,
    price INT,
    FOREIGN KEY (order_id) REFERENCES orders (id) ON DELETE CASCADE,
    FOREIGN KEY (food_id) REFERENCES foods (id) ON DELETE SET NULL
);

-- 7. Dummy Data (Sample)
INSERT INTO restaurants (name, description) VALUES
('Warung Pak Budi', 'Masakan rumahan enak dan terjangkau'),
('Ayam Geprek Mantap', 'Ayam geprek pedas');

INSERT INTO foods (restaurant_id, name, description, price) VALUES
(1, 'Nasi Goreng Spesial', 'Nasi goreng lengkap dengan telur & ayam', 25000),
(1, 'Soto Ayam', 'Soto hangat dengan suwiran ayam', 20000),
(2, 'Ayam Geprek Original', 'Ayam geprek sambal bawang', 22000),
(2, 'Ayam Geprek Level 5', 'Pedas mantap level 5', 23000);