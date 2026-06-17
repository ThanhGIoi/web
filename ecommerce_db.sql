CREATE DATABASE IF NOT EXISTS ecommerce_db;
USE ecommerce_db;

CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    role VARCHAR(20) DEFAULT 'user'
);

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    category VARCHAR(100),
    price DOUBLE NOT NULL,
    image VARCHAR(255),
    stock INT DEFAULT 10
);

CREATE TABLE cart (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT DEFAULT 1,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    total_amount DOUBLE NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'Pending',
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE order_items (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    price DOUBLE NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

-- Insert admin
INSERT INTO users (name, email, password, role) VALUES ('Admin', 'admin@shop.com', 'admin123', 'admin');
INSERT INTO users (name, email, password, role) VALUES ('Test User', 'user@shop.com', 'user123', 'user');

-- Insert sample products (Sports & Activewear)
INSERT INTO products (name, description, category, price, image, stock) VALUES 
('Áo Thun Cổ Tròn Jacquard Exdry Performance World Cup', 'Áo thun thể thao cổ tròn chất liệu Jacquard Exdry cao cấp, thấm hút mồ hôi nhanh khô, phù hợp với hoạt động thể thao và chơi pickleball. Thiết kế World Cup năng động, thoải mái.', 'Clothing', 12.99, 'images/ao-thun-co-v-jacquard-exdry-performance-world-cup-thumb-12.avif', 50),
('Áo T-Shirt Pickleball Nam Zero Mark Xanh Lá', 'Áo t-shirt pickleball nam cổ tròn Zero Mark, chất liệu vải thể thao cao cấp co giãn 4 chiều. Màu xanh lá nổi bật, giúp bạn tự tin trên sân đấu.', 'Clothing', 8.99, 'images/ao-tshirt-pickleball-nam-co-v-zero-mark-xanh-la-nhat_10.avif', 30),
('Áo T-Shirt Pickleball Nữ Zero Mark Navy', 'Áo t-shirt pickleball nữ cổ tròn Zero Mark, thiết kế dành riêng cho nữ với form dáng ôm nhẹ nhàng. Màu Navy thanh lịch, chất vải mềm mại co giãn.', 'Clothing', 8.99, 'images/ao-tshirt-pickleball-nu-co-v-zero-mark-navy_8.avif', 30),
('Quần Short Nam PKB Ess Exdry 1/2 Đen', 'Quần short nam thể thao PKB Ess Exdry 1/2, chất liệu Exdry thấm hút mồ hôi nhanh khô. Thiết kế thể thao năng động, màu đen cơ bản dễ phối đồ.', 'Clothing', 10.99, 'images/quan-short-nam-pkb-ess-exdry-1-2-den_83.avif', 40);
