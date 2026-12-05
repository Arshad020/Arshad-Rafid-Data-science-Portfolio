-- Name: Arshad Rafid class (5B12-C8)

USE Bank;


-- Creating customers table
CREATE TABLE customers AS
SELECT
    customer_id,
    first_name,
    last_name,
    city
FROM banking_database_xlsx;

-- Q1. (1 mark) Write a query to show each customer's 
-- full name (first name and last name with a space between) as full_name.

SELECT
    CONCAT(first_name, ' ', last_name) AS full_name
FROM customers;

-- Creating accounts table
CREATE TABLE accounts  AS
SELECT
    account_id,
    customer_id,
    account_type, 
    balance
FROM banking_database_xlsx;

-- Q2. (1 mark) Show account_id and balance, plus a column balance_in_thousands that 
-- divides the balance by 1000 and rounds it to 1 decimal place.
SELECT
    account_id,
    balance,
    ROUND(balance / 1000, 1) AS balance_in_thousands
FROM accounts;

-- Creat transactions table
CREATE TABLE transactions AS
SELECT
    transaction_id, 
    account_id, 
    transaction_amount, 
    transaction_date
FROM banking_database_xlsx;

-- Q3. (1 mark) Show all
-- transactions from the last 60 days, with the newest transaction first.

SELECT *
FROM transactions
WHERE transaction_date >= DATE_SUB(CURDATE(), INTERVAL 60 DAY)
ORDER BY transaction_date DESC;

-- Q4. (1 mark) Find the total number of
-- accounts, the total balance, and the average balance in the accounts table.

SELECT
    COUNT(*) AS total_accounts,
    SUM(balance) AS total_balance,
    AVG(balance) AS average_balance
FROM accounts;

-- Q5. (1 mark) Show the total balance for each customer
--  (customer_id and total_balance), sorted from highest to lowest.
SELECT
    customer_id,
    SUM(balance) AS total_balance
FROM accounts
GROUP BY customer_id
ORDER BY total_balance DESC;

-- Q6. (1 mark) Show first_name and city from customers. If city is NULL, 
-- display 'Unknown' instead.

SELECT
    first_name,
    IFNULL(city, 'Unknown') AS city
FROM customers;

-- Q7. (1 mark) Using a CASE statement, show account_id, balance, and category: balance = 0 → 'Zero balance',
-- below 50,000 → 'Basic', 50,000 or more → 'Premium'.
SELECT
    account_id,
    balance,
    CASE
        WHEN balance = 0 THEN 'Zero balance'
        WHEN balance < 50000 THEN 'Basic'
        ELSE 'Premium'
    END AS category
FROM accounts;

-- Q8. (1 mark) Show each customer's first_name, account_type,
-- and balance by joining customers and accounts on customer_id.
SELECT
    customers.first_name,
    accounts.account_type,
    accounts.balance
FROM customers
JOIN accounts
    ON customers.customer_id = accounts.customer_id;

-- Create loans table
CREATE TABLE loans AS
SELECT
   loan_id,
   customer_id, 
   loan_type, 
   principal_amount
FROM banking_database_xlsx;


-- Q9. (1 mark) Show every customer's first_name with their loan_type and principal_amount. 
-- Customers with no loan must still appear in the result.

SELECT
    customers.first_name,
    loans.loan_type,
    loans.principal_amount
FROM customers
LEFT JOIN loans
    ON customers.customer_id = loans.customer_id;

-- Q10. (1 mark) Show all accounts
-- whose balance is greater than the average balance of all accounts.
SELECT *
FROM accounts
WHERE balance > (
    SELECT AVG(balance)
    FROM accounts
);
