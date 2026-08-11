-- 1. Create the Product table
CREATE TABLE Product (
    Product_id VARCHAR2(20) PRIMARY KEY,
    Product_Name VARCHAR2(20) NOT NULL,
    Price NUMBER CHECK (Price > 0)
);

-- 2. Create the Customer table
CREATE TABLE Customer (
    Customer_id VARCHAR2(20) PRIMARY KEY,
    Customer_Name VARCHAR2(20) NOT NULL,
    Customer_Tel NUMBER
);

-- 3. Create the Orders table (with Foreign Keys referencing the tables above)
CREATE TABLE Orders (
    Customer_id VARCHAR2(20),
    Product_id VARCHAR2(20),
    Quantity NUMBER,
    Total_amount NUMBER,
    CONSTRAINT fk_customer FOREIGN KEY (Customer_id) REFERENCES Customer(Customer_id),
    CONSTRAINT fk_product FOREIGN KEY (Product_id) REFERENCES Product(Product_id)
);

-- 4. Add Category column to the Product table
ALTER TABLE Product ADD Category VARCHAR2(20);

-- 5. Add OrderDate column to the Orders table with SYSDATE as default
ALTER TABLE Orders ADD OrderDate DATE DEFAULT SYSDATE;