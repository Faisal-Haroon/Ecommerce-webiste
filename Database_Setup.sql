CREATE DATABASE ECommerceDB;
GO

USE ECommerceDB;
GO

CREATE TABLE Products (
    ProductId INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    Price DECIMAL(18,2) NOT NULL,
    ImageUrl NVARCHAR(200),
    Category NVARCHAR(50)
);
GO

INSERT INTO Products (Name, Price, ImageUrl, Category) VALUES
('Wireless Headphones', 4500.00, 'Images/headphone.png', 'Electronics'),
('Denim Jeans', 1800.00, 'Images/jeans.png', 'Clothes'),
('Running Sneakers', 3500.00, 'Images/sneakers.png', 'Clothes'),
('Bluetooth Speaker', 2500.00, 'Images/speaker.png', 'Electronics'),
('Aviator Sunglasses', 1200.00, 'Images/sunglasses.png', 'Accessories'),
('Cotton T-Shirt', 800.00, 'Images/tshirt.png', 'Clothes'),
('Leather Wallet', 1500.00, 'Images/wallet.png', 'Accessories'),
('Smart Watch', 5500.00, 'Images/watch.png', 'Electronics'),
('Smartphone Stand', 1200.00, 'Images/phonestand.png', 'Accessories'),
('Wireless Mouse', 2500.00, 'Images/mouse.png', 'Electronics'),
('Mechanical Keyboard', 8500.00, 'Images/keyboard.png', 'Electronics'),
('Denim Jacket', 4500.00, 'Images/jacket.png', 'Clothes'),
('Gaming Headset', 6500.00, 'Images/gamingheadset.png', 'Electronics'),
('Power Bank 10000mAh', 3500.00, 'Images/powerbank.png', 'Electronics'),
('Leather Belt', 1800.00, 'Images/belt.png', 'Accessories'),
('Cotton Socks (Pack of 3)', 800.00, 'Images/socks.jpg', 'Clothes'),
('Laptop Backpack', 3200.00, 'Images/laptopbag.png', 'Accessories'),
('Smart LED Bulb', 1400.00, 'Images/bulb.png', 'Electronics');
GO
