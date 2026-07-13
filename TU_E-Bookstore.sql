CREATE DATABASE TUs_EBookstore;

CREATE TABLE Books (
  BookID INT PRIMARY KEY,
  Title VARCHAR(300),
  Author VARCHAR(200),
  Genre VARCHAR(200),
  ISBN VARCHAR(200),
  PublishedDate DATE,
  Publisher VARCHAR(300),
  QuantityInWarehouse INT
);

CREATE TABLE Orders (
  OrderID INT PRIMARY KEY,
  BookID INT,
  QuantityOrdered INT,
  OrderDate DATE,
  Status VARCHAR(300),
  FOREIGN KEY (BookID) REFERENCES Books(BookID)
);

-- Sample data only — in production, passwords would be hashed, never stored in plain text.
CREATE TABLE Customers (
  CustomerID INT PRIMARY KEY,
  FirstName VARCHAR(300),
  LastName VARCHAR(300),
  Email VARCHAR(300),
  Password VARCHAR(300),
  RegistrationDate DATE
);

CREATE TABLE Reviews (
  ReviewID INT PRIMARY KEY,
  BookID INT,
  CustomerID INT,
  Score INT,
  FeedbackText TEXT,
  ReviewDate DATE,
  FOREIGN KEY (BookID) REFERENCES Books(BookID),
  FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE ShoppingCart (
  CartID INT PRIMARY KEY,
  CustomerID INT,
  BookID INT,
  Quantity INT,
  TotalCost DECIMAL(11,2),
  DateAdded DATE,
  FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
  FOREIGN KEY (BookID) REFERENCES Books(BookID)
);

CREATE TABLE Receipts (
  ReceiptID INT PRIMARY KEY,
  CustomerID INT,
  OrderID INT,
  TotalCost DECIMAL(11,2),
  PaymentDate DATE,
  FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
  FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

CREATE TABLE Warehouse (
  WarehouseID INT PRIMARY KEY,
  BookID INT,
  QuantityInStock INT,
  FOREIGN KEY (BookID) REFERENCES Books(BookID)
);

CREATE TABLE Feedbacks (
  FeedbackID INT PRIMARY KEY,
  BookID INT,
  CustomerID INT,
  Score INT,
  FeedbackText TEXT,
  FeedbackDate DATE,
  FOREIGN KEY (BookID) REFERENCES Books(BookID),
  FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
CREATE TABLE PaymentsReceived (
  PaymentID INT PRIMARY KEY,
  CustomerID INT,
  AmountReceived DECIMAL(11,2),
  PaymentDate DATE,
  FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

select *from Books;
select *from Orders;
select *from Customers;
select *from Reviews;
select *from ShoppingCart;
select *from Receipts;
select *from Warehouse;
select *from Feedbacks;



Insert into Books (BookID, Title, Author, Genre, ISBN, PublishedDate, Publisher, QuantityInWarehouse)
values
	(2, 'The Dark Tower', 'Stephen King and American Gods by Neil Gaiman.', 'Dark Fantacy', '882-836927382', '1982-06-10', 'Donald M. Grant Publisher, Inc.', 10),
	(4, 'Frankenstein', 'Mary Shelley ', 'Body Horror', '967-928368293', '1965-07-05', 'Lackington', 16),
	(6, 'The Heist', 'Daniel Silva', 'Mystery, Crime', '968-826291392', '2014-07-15', 'Debut Publicstion', 11),
	(8, 'The Time Machine ', 'H.G Wells', 'Science Fiction', '978-026381638', '1985-02-13', 'Gollancz', 19),
	(1, 'Life and Faith', 'Vasily Grossman', 'History', '978-22-300-32', '1960', 'Charles Scribners Sons', 18),
	(3, 'Pride and Prejudice', 'Jane Austen', 'Fiction, Romance', '978-1-68117-534-3', '1813-01-28', 'T. Egerton, Whitehall', 15),
	(5, 'Accountancy', 'Ram Prasad', 'Education', '883-273-2-128', '2021-09-22', 'KEC Publications', 30),
	(7, 'Rich dad Poor dad', 'Robert Kiyosaki', 'Non-fiction', '9-723-237-1', '1997-04-09', 'Warner Books', 12),
	(9, 'Introduction to database', 'Gopal Yadav', 'Education', '938-273-23-23-2', '2000-01-18', 'Asmita Publications', 10),
	(10, 'Twisted Love', 'Ana Huang', 'Dark Romance', '97-92-183-22', '2021-04-21', 'Bloom Books', 30);

Insert INTO Orders (OrderID, BookID, QuantityOrdered, OrderDate, Status)
VALUES
(3, 3, 4, '2024-09-11', 'Completed'),
(2, 4, 2, '2022-09-12', 'Shipped'),
(1, 3, 3, '2023-09-13', 'Pending'),
(5, 2, 5, '2023-09-14', 'Processing'),
(4, 1, 3, '2022-09-15', 'Shipped');

----insert information into table customers about the customer---
INSERT INTO Customers (CustomerID, FirstName, LastName, Email, Password, RegistrationDate)
VALUES  (1, 'Sarindra','Shrestha', 'sarindra.shrestha@example.com', 'dirj11', '2023-09-11'),
		(2, 'Sumina', 'Tamang','sumina.tamang@example.com', 'fidna2', '2023-09-14'),
		(3, 'Paridhi', 'Giri', 'paridhi.giri@example.com', 'wdwdj@', '2023-09-13'),
		(4, 'Srijan', 'Karki', 'srijan.karki@example.com', 'fuuus87!', '2022-09-12'),
		(5, 'Parbej', 'Alam', 'parbej.alam@example.com', 'wdnqjb#&', '2024-09-11'),
		(6, 'Kopila', 'Shrestha', 'kopila.shrestha@example.com', 'otyns.#', '2022-09-15'),
		(7, 'Aayusha', 'Shrestha', 'aayusha.shrestha@example.com', 'sjehb%', '2023-09-13'),
		(8, 'Naruto', 'Uzumaki', 'naruto.uzumaki@example.com', 'bejrh$', '2023-09-14'),
		(9, 'Itachi', 'Uchiha', 'itachi.uchiha@example.com', 'unmes@', '2022-09-15'),
		(10,'Kiyotaka', 'Ayanokauji', 'kiyotaka.ayanokouji@example.com', 'isnrsy(7)', '2024-09-11');

-----insert information in review provided by customer----		
INSERT INTO Reviews (ReviewID, BookID, CustomerID, Score, FeedbackText, ReviewDate)
VALUES
  (1, 2, 2, 7, 'Amazing!', '2023-03-15'),
  (2, 5, 4, 8, 'Very much engaging and east to learn!', '2023-03-16'),
  (3, 7, 3, 9, 'Life leassons learned!', '2023-09-13'),
  (4, 3, 5, 6, 'Awesome story.', '2023-09-17'),
  (5, 10, 2, 10, 'A masterpiece of dark romance.', '2023-09-16');

  -- Insert sample data into ShoppingCart table price in $
INSERT INTO ShoppingCart (CartID, CustomerID, BookID, Quantity, TotalCost, DateAdded)
VALUES
  (11, 1, 5, 1, 100, '2023-03-11'),
  (66, 2, 4, 4, 200, '2023-03-12'),
  (33, 3, 3, 5, 500, '2023-03-13'),
  (55, 4, 2, 2, 250, '2023-03-14'),
  (22, 5, 1, 1, 380, '2023-03-15');

  -- Insert sample data into Receipts table
INSERT INTO Receipts (ReceiptID, CustomerID, OrderID, TotalCost, PaymentDate)
VALUES
  (101, 1, 1, 22.99, '2023-09-14'),
  (102, 2, 2, 19.92, '2022-09-13'),
  (103, 3, 3, 69.92, '2023-03-13'),
  (104, 4, 4, 69.99, '2023-03-14'),
  (105, 5, 5, 10.97, '2023-03-15');

  -- Insert sample data into Warehouse table
INSERT INTO Warehouse (WarehouseID, BookID, QuantityInStock)
VALUES
  (210, 5, 20),
  (209, 2, 19),
  (208, 3, 12),
  (207, 10, 22),
  (206, 1, 10),
  (205, 4, 15),
  (204, 7, 22),
  (203, 6, 12),
  (202, 9, 22),
  (201, 8, 12);

  -- Insert sample data into Feedbacks table
INSERT INTO Feedbacks (FeedbackID, BookID, CustomerID, Score, FeedbackText, FeedbackDate)
VALUES
  (301, 5, 1, 5, 'Enjoyed the mystery and suspense!', '2023-03-15'),
  (302, 2, 2, 3, 'Magical world, loved every bit of it!', '2023-03-16'),
  (303, 3, 3, 4, 'Epic fantasy adventure!', '2023-03-17'),
  (304, 1, 4, 4, 'Classic that everyone should read.', '2023-03-18'),
  (305, 4, 5, 5, 'A masterpiece of literature.', '2023-03-19');

  -- Insert sample data into PaymentsReceived table
INSERT INTO PaymentsReceived (PaymentID, CustomerID, AmountReceived, PaymentDate)
VALUES
  (501, 1, 22.99, '2022-09-13'),
  (502, 2, 19.92, '2022-09-14'),
  (503, 3, 69.92, '2022-09-17'),
  (504, 4, 69.99, '2022-09-13'),
  (505, 5, 10.97, '2022-09-10');