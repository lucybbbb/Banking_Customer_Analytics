CREATE DATABASE banking_customer_analytics;
USE banking_customer_analytics;
SELECT DATABASE();
CREATE TABLE bank_data (
    Branch_ID INT NOT NULL,
    City VARCHAR(50),
    Region VARCHAR(20),
    Firm_Revenue DECIMAL(15,2),
    Expenses DECIMAL(15,2),
    Profit_Margin DECIMAL(8,2),
    Firm_Revenue_Missing BOOLEAN NOT NULL,
    PRIMARY KEY (Branch_ID)
);
DESCRIBE bank_data;
-- local infile is disabled, checks required -- 
SHOW GLOBAL VARIABLES LIKE '%infile%';
SET GLOBAL local_infile = 1;
SHOW GLOBAL VARIABLES LIKE '%infile%'; 

-- local infile is on, the data file will be loaded --
LOAD DATA LOCAL INFILE "E:/projects data/Banking_Customer_Analytics/cleaned_data/bank_data_cleaned.csv"
INTO TABLE bank_data 
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- verification - 
SELECT COUNT(*) FROM bank_data;

-- customer_data table to be created - 
CREATE TABLE customer_data (
    Customer_ID  INT NOT NULL, 
    Branch_ID INT, 
    Age INT, 
    Customer_Type VARCHAR(50), 
    City VARCHAR(100), 
    Region VARCHAR (50), 
    Bank_Name VARCHAR(100), 
    Customer_Type_Missing BOOLEAN NOT NULL,
    City_Missing BOOLEAN NOT NULL,
    PRIMARY KEY (Customer_ID),
    FOREIGN KEY (Branch_ID) REFERENCES bank_data(Branch_ID)
);
DESCRIBE bank_data;
LOAD DATA LOCAL INFILE "E:/projects data/Banking_Customer_Analytics/cleaned_data/customer_data_cleaned.csv"
INTO TABLE customer_data 
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
        Customer_ID,
    Age,
    Customer_Type,
    City,
    Region,
    Bank_Name,
    Branch_ID,
    Age_Missing,
    Customer_Type_Missing,
    City_Missing
);

SELECT COUNT(*) FROM customer_data;
DESCRIBE customer_data;
-- Age_Missing column is missing; table alter -- 
ALTER table customer_data
ADD COLUMN Age_Missing BOOLEAN NOT NULL DEFAULT FALSE;
DESCRIBE customer_data;
SELECT COUNT(*) FROM customer_data;

-- transaction_data table to be created -- 
CREATE TABLE transaction_data (
    Transaction_ID INT NOT NULL,
    Customer_ID INT,
    Account_Type VARCHAR(50),
    Total_Balance DECIMAL(15,2),
    Transaction_Amount DECIMAL(15,2),
    Investment_Amount DECIMAL(15,2),
    Investment_Type VARCHAR(50),
    Transaction_Date DATE,
    PRIMARY KEY (Transaction_ID),
    FOREIGN KEY (Customer_ID)
        REFERENCES customer_data(Customer_ID)
);
LOAD DATA LOCAL INFILE 'E:/projects data/Banking_Customer_Analytics/cleaned_data/transaction_data_cleaned.csv'
INTO TABLE transaction_data
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
DESCRIBE transaction_data;
SELECT COUNT(*) FROM transaction_data;