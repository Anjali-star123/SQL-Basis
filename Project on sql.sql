-- Drop Tables if exist
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Customers;
DROP TABLE IF EXISTS Books;

-- Create Books Table
CREATE TABLE Books (
    Book_ID SERIAL PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price NUMERIC(10, 2),
    Stock INT
);

-- Create Customers Table
CREATE TABLE Customers (
    Customer_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(150)
);

-- Create Orders Table
CREATE TABLE Orders (
    Order_ID SERIAL PRIMARY KEY,
    Customer_ID INT REFERENCES Customers(Customer_ID),
    Book_ID INT REFERENCES Books(Book_ID),
    Order_Date DATE,
    Quantity INT,
    Total_Amount NUMERIC(10, 2)
);

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

--import data into books table...IMPORTED FROM TABLES

             ------BASIC QUERIES----------
--1...RETRIEVE ALL THE BOOKS IN THE 'FINCTION' GENRE
SELECT * FROM Books
WHERE Genre='Fiction';
--2...Find books published after the year 1950
SELECT * FROM Books
WHERE published_year>1950;
--3...List all the customers from Canada
SELECT * FROM Customers
WHERE Country='Canada';
--4...Show orders placed in november 2023;
SELECT * FROM Orders
WHERE Order_date BETWEEN '2023-11-01' AND '2023-11-30';
--5...Retrieve the total stock of books available
SELECT SUM(Stock) AS Total_stock 
FROM Books;
--6...Find the details of the most expensive book:
SELECT * FROM Books ORDER BY Price DESC LIMIT 1;
--7...show all customers who ordered more than 1 quantity of a book:
SELECT * FROM Orders
WHERE Quantity > 1;
--8...Retrieve all orders where the total amount exceeds $20:
SELECT * FROM Orders
WHERE Total_amount > 20;
--9...List all genres available in the Books table
SELECT DISTINCT Genre FROM Books;
-- 10...Find the book with the lowest stock
SELECT * FROM Books ORDER BY Stock ASC LIMIT 1;
--11...calculate the total revenue generated from all orders
SELECT SUM(Total_amount) AS Total_revenue FROM Orders;

               --************Advanced queries***************
--1... retrieve the total number of books sold for each genre
SELECT b.Genre,SUM(o.quantity) AS Total_Books_sold
FROM Orders o
JOIN Books b ON o.book_id=b.book_id 
GROUP BY b.Genre;
--Find the average price of books in fantasy genre
SELECT  AVG(Price) AS Avg_price_fantasy FROM Books
WHERE Genre='Fantasy';
--list customers who have placed at least 2 orders
SELECT c.name, o.Customer_id, COUNT(o.Order_id) AS Order_count
FROM Orders o
JOIN Customers c ON o.Customer_id=c.customer_id
GROUP BY o.Customer_id, c.Name
HAVING COUNT(o.Customer_id)>=2 ;
--4...find the most frequently ordered book
SELECT o.book_id, b.Title, COUNT(o.order_id) AS Order_count
FROM Orders o
JOIN Books b ON o.Book_Id = o.Book_Id
GROUP BY o.Book_id, b.Title
ORDER BY Order_count DESC LIMIT 1;

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;
--5... show the top 3 most expensive books of 'Fantasy' Genre
SELECT Title, Genre,Price FROM Books
WHERE Genre='Fantasy' ORDER BY Price DESC LIMIT 3;
--6... Retrieve the total quantity of books sold by each auther
SELECT b.author, SUM(o.Quantity) AS Sold_quantity
FROM Orders o
join Books b ON b.Book_id = o.Book_id
GROUP BY b.author;
--7...List the cities where customers who spent over $30 are located
SELECT DISTINCT c.City, o.Total_amount
FROM Orders o
JOIN Customers c ON c.customer_id=o.customer_id
WHERE o.Total_amount > 300;
--8... find the customer who spent the most on orders
SELECT c.name, c.customer_id, SUM(o.total_amount) AS Total_spent
FROM Orders o
JOIN Customers c ON c.customer_id=o.customer_id
GROUP BY c.name, c.Customer_id
ORDER BY Total_spent DESC LIMIT 1;
--9...Calculate the stock remaining after fulfilling all orders
SELECT b.book_id, b.title, b.stock,COALESCE(SUM( o.Quantity), 0) AS Order_quantity,
b.stock-COALESCE(SUM( o.Quantity), 0) AS remaining_quantity
FROM Books b
LEFT JOIN orders o ON b.book_id=o.book_id
GROUP BY b.book_id ORDER BY b.book_id ASC;



