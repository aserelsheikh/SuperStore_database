-- In this SQL file, write (and comment!) the schema of your database, including the CREATE TABLE, CREATE INDEX, CREATE VIEW, etc. statements that compose it
CREATE DATABASE `Superstore`
USE `Superstore`

-- Stocks table
CREATE TABLE `stocks` (
    `id` INT AUTO_INCREMENT,
    `name` VARCHAR(155) NOT NULL,
    `quantity` DECIMAL(10,2),
    `total_price` INT NOT NULL CHECK(`total_price` != 0),
    `datetime` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY(`id`)
);

-- Category table
CREATE TABLE `category` (
    `id` INT AUTO_INCREMENT,
    `stock_id` INT NOT NULL,
    `category` ENUM('vegetables', 'fruits', 'meat_products', 'packaging', 'spendings', 'spices', 'grocery', 'other') NOT NULL,
    `price` INT NOT NULL,
    `datetime` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    FOREIGN KEY (`stock_id`) REFERENCES `stocks`(`id`),
    INDEX `idx_category_category` (`category`)
);

-- Customers table
CREATE TABLE `customers` (
    `id` INT AUTO_INCREMENT,
    `name` VARCHAR(100) NOT NULL UNIQUE,
    `address` VARCHAR(200),
    `phone` VARCHAR(100),
    PRIMARY KEY (`id`)
);

-- Receipts table
CREATE TABLE `receipts` (
    `id` INT AUTO_INCREMENT,
    `datetime` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `stock_id` INT NOT NULL,
    `quantity_saled` DECIMAL(10,2),
    `price` INT NOT NULL,
    PRIMARY KEY (`id`),
    FOREIGN KEY (`stock_id`) REFERENCES `stocks`(`id`),
    INDEX `idx_receipts_stock_id` (`stock_id`)
);

-- Sales table
CREATE TABLE `sales` (
    `id` INT AUTO_INCREMENT,
    `datetime` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `receipt_id` INT NOT NULL,
    `customer_id` INT NOT NULL,
    `total_price` INT NOT NULL,
    `paid` INT NOT NULL,
    PRIMARY KEY (`id`),
    FOREIGN KEY (`receipt_id`) REFERENCES `receipts`(`id`),
    FOREIGN KEY (`customer_id`) REFERENCES `customers`(`id`),
    INDEX `idx_sales_datetime` (`datetime`)
);

-- Clean View for CSV export
CREATE OR REPLACE VIEW `clean_sales_export` AS
SELECT
    s.datetime AS `sale_datetime`,
    cu.name AS `customer_name`,
    cu.phone AS `customer_phone`,
    st.name AS `item_name`,
    c.category AS `item_category`,
    r.quantity_saled,
    r.price AS `unit_price`,
    (r.quantity_saled * r.price) AS `total_item_price`,
    s.total_price AS `receipt_total`,
    s.paid AS `amount_paid`
FROM `sales` s
JOIN `receipts` r ON s.receipt_id = r.id
JOIN `stocks` st ON r.stock_id = st.id
JOIN `category` c ON st.id = c.stock_id
JOIN `customers` cu ON s.customer_id = cu.id;

CREATE INDEX `stock_id_index` ON `stocks` (`id`);
CREATE INDEX `customer_id_index` ON `customers` (`id`);
CREATE INDEX `receipt_id_index` ON `receipts` (`id`);
CREATE INDEX `datetime_index` ON `stocks` (`datetime`);