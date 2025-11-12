DROP TABLE IF EXISTS Books
CREATE TABLE Books
(
Book_ID SERIAL PRIMARY KEY,
Title varchar(100),
Author varchar(100),
Genre varchar(50),
Published_Year int,
Price NUMERIC(10,2),
Stock int
)

DROP TABLE IF EXISTS Customers
CREATE TABLE Customers
(
Customer_ID SERIAL PRIMARY KEY,
Name varchar(100),
Email varchar(100),
Phone varchar(15),
City varchar(50),
Country varchar(150)
)

DROP TABLE IF EXISTS Orders
CREATE TABLE Orders
(
Order_ID SERIAL PRIMARY KEY,
Customer_ID int REFERENCES Customers(Customer_ID),
Book_ID INT REFERENCES Books(Book_ID),
Order_Date DATE,
Quantity INT,
Total_Amount NUMERIC(10,2)
)

SELECT * FROM Books
SELECT * FROM Customers
SELECT * FROM Orders

---import data---
COPY Books(Book_ID,Title,Author,Genre,Published_Year,Price,Stock)
FROM 'C:\Users\beaut\OneDrive\Desktop\Dataanalyst\SQL\Projects\Books.csv'
CSV HEADER

--1)Rtrieve all books in the "Fiction" genre
SELECT * FROM Books
WHERE Genre='Fiction'

--2)Find Books published after the year 1950
SELECT * FROM Books
WHERE Published_Year>1950

--3) List all customers from the canada
SELECT * FROM Customers
WHERE Country='Canada'

--4)Show orders placed in Novemeber 2023
SELECT * FROM Orders

SELECT * FROM Orders
WHERE Order_date BETWEEN '2023-11-01' AND '2023-11-30'

--5)Retrieve the total stocks of books available

SELECT * FROM Books

SELECT SUM(Stock) AS Total_stock
FROM Books

--6)Find the details of the most expensive book

SELECT * FROM Books ORDER BY Price DESC
LIMIT 1

--7)Show all customers who ordered more than 1 quantity of a book
SELECT * FROM Orders

SELECT * FROM Orders
WHERE Quantity>1

--8)Retrieve all orders where the total amount exceeds $20
SELECT * FROM Orders
WHERE Total_amount>20

--9)List all the genres available in the books table

SELECT DISTINCT Genre FROM Books 

--10)Find the books with the lowest stock
SELECT * FROM Books ORDER BY Stock ASC
LIMIT 1

--11)Calculate the total revenue generated from all orders
SELECT SUM(Total_amount) AS Revenue
FROM Orders

---Advance questions--

--1) Retrieve the total number of books sold for each genre
select * from orders

SELECT b.Genre, SUM(o.Quantity) AS Total_books_sold 
FROM Orders o
JOIN Books b ON o.book_id=b.book_id
GROUP BY b.Genre

--2)Find the average price of books in the "Fantasy genre"
SELECT AVG(price) AS Average_price
FROM Books
WHERE Genre='Fantasy'

--3)List customers who have placed at atleast 2 orders
SELECT Customer_id, COUNT(Order_id) AS Order_count
FROM Orders
Group by Customer_id
HAVING COUNT(Order_id)>=2
--with the join to show customer name as well

SELECT o.customer_id, c.name, COUNT(o.order_id) AS order_count
FROM orders o
JOIN customers c ON o.customer_id=c.customer_id
GROUP BY o.customer_id, c.name
HAVING COUNT(order_id)>=2

--4) Find the most frequently ordered book
SELECT Book_id, COUNT(order_id)AS Order_count
FROM Orders
GROUP BY Book_id
ORDER BY ORDER_COUNT DESC
LIMIT 1

--IF i want to see the name of the book
SELECT o.book_id, b.title, COUNT(o.order_id) AS Order_count
FROM Orders o
JOIN Books b  ON o.book_id=b.book_id
GROUP BY o.book_id, b.title
ORDER BY Order_count DESC
LIMIT 1

--5)Show the top 3 most expensive books of 'Fantasy' Genre
SELECT * from Books
WHERE Genre='Fantasy'
ORDER BY Price DESC
LIMIT 3

--6)Retrieve the total quantity of books sold by each author
SELECT b.author, SUM(o.quantity) AS Total_quantity_sold
FROM Orders o
JOIN Books b ON o.book_id=b.book_id
GROUP BY b.author

--7)List the cities where customers who spent over $30 are located

SELECT DISTINCT c.city, total_amount
FROM Orders o
JOIN Customers c ON o.customer_id=c.customer_id
WHERE o.total_amount>30

--8)Find the customer who spent the most on orders
SELECT c.customer_id, c.name, SUM(o.total_amount) AS Total_spent
FROM Orders o
JOIN Customers c ON o.customer_id=c.customer_id
GROUP BY c.customer_id, c.name
ORDER BY Total_spent DESC LIMIT 1

--9)Calculate the stock remaining after fulfilling all orders

SELECT b.book_id, b.title, b.stock, COALESCE(SUM(o.quantity),0)AS Order_quantity,
b.stock-COALESCE(SUM(o.quantity),0) AS Remaining_quantity
FROM Books b
LEFT JOIN Orders o ON b.book_id=o.book_id
GROUP BY b.book_id
ORDER BY b.book_id ASC
