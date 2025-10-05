DROP TABLE Restaurant CASCADE CONSTRAINTS;
DROP TABLE Suppliers CASCADE CONSTRAINTS;
DROP TABLE MenuItems CASCADE CONSTRAINTS;
DROP TABLE Customers CASCADE CONSTRAINTS;
DROP TABLE Employees CASCADE CONSTRAINTS;
DROP TABLE Orders CASCADE CONSTRAINTS;
DROP TABLE OrderDetails CASCADE CONSTRAINTS;
DROP TABLE PaymentMethods CASCADE CONSTRAINTS;
DROP TABLE Payments CASCADE CONSTRAINTS;
DROP TABLE Ingredients CASCADE CONSTRAINTS;
DROP TABLE IngredientList CASCADE CONSTRAINTS;
DROP TABLE Feedback CASCADE CONSTRAINTS;


CREATE TABLE Restaurant (
    RestaurantID CHAR(3) PRIMARY KEY,
    Name VARCHAR(20) NOT NULL,
    ContactInfo VARCHAR(100),
    Address VARCHAR(200)
);

CREATE TABLE Suppliers (
    SupplierID CHAR(3) PRIMARY KEY,
    Name VARCHAR(20) NOT NULL,
    ContactInfo VARCHAR(100),
    Address VARCHAR(100)
);

CREATE TABLE MenuItems (
    MenuItemID CHAR(3) PRIMARY KEY,
    Name VARCHAR(20) NOT NULL,
    Price NUMERIC(10, 2) CHECK(Price > 0),
    Category VARCHAR(20)
);

CREATE TABLE Customers (
    CustomerID CHAR(3) PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    PhoneNumber NUMERIC(20) UNIQUE,
    Email VARCHAR(50) UNIQUE,
    Address VARCHAR(200)
);

CREATE TABLE Employees (
    EmployeeID CHAR(3) PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    JobTitle VARCHAR(20),
    Email VARCHAR(50) UNIQUE,
    Address VARCHAR(200),
    RestaurantID CHAR(3),
    FOREIGN KEY (RestaurantID) REFERENCES Restaurant(RestaurantID)
);


CREATE TABLE Orders (
    OrderID CHAR(3) PRIMARY KEY,
    OrderDate DATE NOT NULL,
    TotalAmount NUMERIC(10, 2) CHECK(TotalAmount >0 ),
    CustomerID CHAR(3),
    EmployeeID CHAR(3),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);

CREATE TABLE OrderDetails (
    OrderID CHAR(3),
    MenuItemID CHAR(3),
    Quantity NUMERIC(3) CHECK (Quantity > 0),
    Description VARCHAR(200) DEFAULT 'None' NOT NULL,
    PRIMARY KEY (OrderID, MenuItemID),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (MenuItemID) REFERENCES MenuItems(MenuItemID)
);

CREATE TABLE PaymentMethods (
    PaymentMethodID VARCHAR(3) PRIMARY KEY NOT NULL,
    Bank VARCHAR(20) NOT NULL,
    PaymentType VARCHAR(20) NOT NULL,
    CHECK (PaymentType IN ('Cash', 'Bank Transfer', 'Credit/Debit Card', 'E-Wallet', 'QR Code', 'Cryptocurrency','Mobile Payments','Visa'))
);
CREATE TABLE Payments (
    OrderID CHAR(3) ,
    Amount NUMERIC(10, 2) NOT NULL,
    PaymentMethodID VARCHAR(3),
    PaymentDate DATE NOT NULL,
    PRIMARY KEY(OrderID,PaymentMethodID),
    FOREIGN KEY (PaymentMethodID) REFERENCES PaymentMethods(PaymentMethodID),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);
CREATE TABLE Ingredients (
    IngredientID CHAR(3),
    Name VARCHAR(20) NOT NULL,
    PricePerKg NUMERIC(10,2) CHECK(PricePerKg >0),
    SupplierID CHAR(3),
    PRIMARY KEY (IngredientID),
    FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID)
);
CREATE TABLE IngredientList (
    MenuItemID CHAR(3) NOT NULL,
    IngredientID CHAR(3),
    Quantity NUMERIC(10,2) CHECK(Quantity>0),
    PRIMARY KEY (MenuItemID, IngredientID),
    FOREIGN KEY (IngredientID) REFERENCES Ingredients(IngredientID),
    FOREIGN KEY (MenuItemID) REFERENCES MenuItems(MenuItemID)
);
CREATE TABLE Feedback (
    FeedbackID CHAR(3) PRIMARY KEY NOT NULL,
    RestaurantID CHAR(3) NOT NULL,
    CustomerID CHAR(3) NOT NULL,
    PostDate DATE NOT NULL,
    Rating NUMERIC(1) CHECK(Rating>0 AND Rating<6),
    Content VARCHAR(500),
    FOREIGN KEY (RestaurantID) REFERENCES Restaurant(RestaurantID),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

INSERT INTO Restaurant VALUES ('R01', 'The Gourmet Spot', '123-456-7890', '1 Main Street');
INSERT INTO Restaurant VALUES ('R02', 'Burger Palace', '987-654-3210', '2 Elm Avenue');
INSERT INTO Restaurant VALUES ('R03', 'Pasta Paradise', '456-123-7890', '3 Oak Street');
INSERT INTO Restaurant VALUES ('R04', 'Sushi Central', '789-654-1230', '4 Pine Lane');
INSERT INTO Restaurant VALUES ('R05', 'Taco Haven', '654-987-3210', '5 Birch Boulevard');
INSERT INTO Restaurant VALUES ('R06', 'Pizza World', '321-456-9870', '6 Maple Avenue');
INSERT INTO Restaurant VALUES ('R07', 'Seafood Delight', '987-321-6540', '7 Cherry Drive');
INSERT INTO Restaurant VALUES ('R08', 'Steak House', '123-789-6540', '8 Cedar Street');
INSERT INTO Restaurant VALUES ('R09', 'Salad Bar', '456-987-1230', '9 Spruce Road');
INSERT INTO Restaurant VALUES ('R10', 'Dessert Corner', '789-123-4560', '10 Redwood Street');

INSERT INTO Suppliers VALUES ('S01', 'Meat Co.', '123-555-0123', '890 Market Street');
INSERT INTO Suppliers VALUES ('S02', 'Veggie Supplies', '987-555-4567', '567 Greenway');
INSERT INTO Suppliers VALUES ('S03', 'Pasta World', '234-555-7890', '342 Pasta Lane');
INSERT INTO Suppliers VALUES ('S04', 'Sushi Ltd.', '456-555-0123', '102 Ocean Avenue');
INSERT INTO Suppliers VALUES ('S05', 'Taco Central', '678-555-2345', '876 Fiesta Blvd');
INSERT INTO Suppliers VALUES ('S06', 'Cheese Heaven', '890-555-6789', '459 Dairy Road');
INSERT INTO Suppliers VALUES ('S07', 'Seafood Inc.', '345-555-3456', '981 Harbor Street');
INSERT INTO Suppliers VALUES ('S08', 'Steakhouse Supply', '123-555-5678', '222 Griller Blvd');
INSERT INTO Suppliers VALUES ('S09', 'Salad Provisions', '678-555-9012', '333 Garden Lane');
INSERT INTO Suppliers VALUES ('S10', 'Baking Delights', '890-555-2345', '101 Dessert Street');


INSERT INTO MenuItems VALUES ('M01', 'Cheeseburger', 12.50, 'Main Course');
INSERT INTO MenuItems VALUES ('M02', 'Salad', 7.75, 'Appetizer');
INSERT INTO MenuItems VALUES ('M03', 'Spaghetti', 15.00, 'Main Course');
INSERT INTO MenuItems VALUES ('M04', 'Sushi', 25.00, 'Main Course');
INSERT INTO MenuItems VALUES ('M05', 'Tacos', 10.00, 'Main Course');
INSERT INTO MenuItems VALUES ('M06', 'Pizza', 14.75, 'Main Course');
INSERT INTO MenuItems VALUES ('M07', 'Lobster', 30.00, 'Main Course');
INSERT INTO MenuItems VALUES ('M08', 'Steak', 35.50, 'Main Course');
INSERT INTO MenuItems VALUES ('M09', 'Greek Salad', 9.25, 'Appetizer');
INSERT INTO MenuItems VALUES ('M10', 'Chocolate Cake', 6.50, 'Dessert');

INSERT INTO Customers VALUES ('C01', 'John Doe', 1234567890, 'johndoe@example.com', '123 Elm Street');
INSERT INTO Customers VALUES ('C02', 'Jane Smith', 9876543210, 'janesmith@example.com', '456 Oak Avenue');
INSERT INTO Customers VALUES ('C03', 'Chris Evans', 8765432190, 'chris@example.com', '789 Cedar Drive');
INSERT INTO Customers VALUES ('C04', 'Emma Stone', 6549873210, 'emma@example.com', '987 Willow Lane');
INSERT INTO Customers VALUES ('C05', 'Michael Brown', 7896541230, 'michael@example.com', '246 Birch Road');
INSERT INTO Customers VALUES ('C06', 'Sophia Taylor', 1237894560, 'sophia@example.com', '135 Maple Court');
INSERT INTO Customers VALUES ('C07', 'James Johnson', 4561237890, 'james@example.com', '369 Oak Terrace');
INSERT INTO Customers VALUES ('C08', 'Isabella Davis', 3216549870, 'isabella@example.com', '147 Spruce Circle');
INSERT INTO Customers VALUES ('C09', 'Liam Wilson', 1597534680, 'liam@example.com', '258 Aspen Way');
INSERT INTO Customers VALUES ('C10', 'Olivia Anderson', 7531598460, 'olivia@example.com', '369 Pine Avenue');

INSERT INTO Employees VALUES ('E01', 'Alice Brown', 'Manager', 'alice@example.com', '789 Pine Road', 'R01');
INSERT INTO Employees VALUES ('E02', 'Bob White', 'Chef', 'bob@example.com', '321 Birch Blvd', 'R01');
INSERT INTO Employees VALUES ('E03', 'Charlie Green', 'Waiter', 'charlie@example.com', '123 Elmwood Street', 'R02');
INSERT INTO Employees VALUES ('E04', 'Diane Black', 'Cashier', 'diane@example.com', '456 Maple Lane', 'R02');
INSERT INTO Employees VALUES ('E05', 'Evan Gray', 'Chef', 'evan@example.com', '789 Spruce Road', 'R03');
INSERT INTO Employees VALUES ('E06', 'Fiona White', 'Manager', 'fiona@example.com', '321 Cedar Avenue', 'R03');
INSERT INTO Employees VALUES ('E07', 'George Brown', 'Waiter', 'george@example.com', '123 Redwood Street', 'R04');
INSERT INTO Employees VALUES ('E08', 'Helen King', 'Hostess', 'helen@example.com', '456 Willow Lane', 'R04');
INSERT INTO Employees VALUES ('E09', 'Ian Harris', 'Chef', 'ian@example.com', '789 Beechwood Drive', 'R05');
INSERT INTO Employees VALUES ('E10', 'Judy Scott', 'Manager', 'judy@example.com', '321 Alder Boulevard', 'R05');
INSERT INTO Employees VALUES ('E11', 'Kevin Blue', 'Waiter', 'kevin@example.com', '123 Ash Road', 'R06');
INSERT INTO Employees VALUES ('E12', 'Linda Green', 'Hostess', 'linda@example.com', '456 Spruce Avenue', 'R06');
INSERT INTO Employees VALUES ('E13', 'Michael Taylor', 'Manager', 'michael@example.com', '789 Cedar Street', 'R07');
INSERT INTO Employees VALUES ('E14', 'Nancy Gray', 'Cashier', 'nancy@example.com', '321 Elm Drive', 'R07');


INSERT INTO Orders VALUES ('O01', TO_DATE('2024-12-10', 'YYYY-MM-DD'), 45.50, 'C01', 'E01');
INSERT INTO Orders VALUES ('O02', TO_DATE('2024-12-11', 'YYYY-MM-DD'), 22.75, 'C02', 'E02');
INSERT INTO Orders VALUES ('O03', TO_DATE('2024-12-12', 'YYYY-MM-DD'), 35.00, 'C03', 'E03');
INSERT INTO Orders VALUES ('O04', TO_DATE('2024-12-13', 'YYYY-MM-DD'), 50.25, 'C04', 'E04');
INSERT INTO Orders VALUES ('O05', TO_DATE('2024-12-14', 'YYYY-MM-DD'), 28.50, 'C05', 'E05');
INSERT INTO Orders VALUES ('O06', TO_DATE('2024-12-15', 'YYYY-MM-DD'), 18.75, 'C06', 'E06');
INSERT INTO Orders VALUES ('O07', TO_DATE('2024-12-16', 'YYYY-MM-DD'), 65.50, 'C07', 'E07');
INSERT INTO Orders VALUES ('O08', TO_DATE('2024-12-17', 'YYYY-MM-DD'), 42.00, 'C06', 'E08');
INSERT INTO Orders VALUES ('O09', TO_DATE('2024-12-18', 'YYYY-MM-DD'), 37.25, 'C05', 'E09');
INSERT INTO Orders VALUES ('O10', TO_DATE('2024-12-19', 'YYYY-MM-DD'), 80.50, 'C10', 'E10');
INSERT INTO Orders VALUES ('O11', TO_DATE('2024-12-20', 'YYYY-MM-DD'), 25.75, 'C10', 'E04');
INSERT INTO Orders VALUES ('O12', TO_DATE('2024-12-21', 'YYYY-MM-DD'), 47.00, 'C05', 'E08');
INSERT INTO Orders VALUES ('O13', TO_DATE('2024-12-22', 'YYYY-MM-DD'), 53.25, 'C07', 'E08');
INSERT INTO Orders VALUES ('O14', TO_DATE('2024-12-23', 'YYYY-MM-DD'), 39.50, 'C04', 'E10');


INSERT INTO OrderDetails VALUES ('O01', 'M01', 2, 'Double Cheeseburger');
INSERT INTO OrderDetails VALUES ('O02', 'M01', 1, 'Veggie Salad');
INSERT INTO OrderDetails VALUES ('O03', 'M03', 3, 'Spaghetti Carbonara');
INSERT INTO OrderDetails VALUES ('O04', 'M04', 1, 'Sushi Platter');
INSERT INTO OrderDetails VALUES ('O05', 'M04', 2, 'Tacos');
INSERT INTO OrderDetails VALUES ('O05', 'M06', 2, 'Margherita Pizza');
INSERT INTO OrderDetails VALUES ('O04', 'M05', 1, 'Sushi Platter');
INSERT INTO OrderDetails VALUES ('O06', 'M04', 2, 'Tacos');
INSERT INTO OrderDetails VALUES ('O09', 'M06', 2, 'Margherita Pizza');
INSERT INTO OrderDetails VALUES ('O04', 'M03', 1, 'Sushi Platter');
INSERT INTO OrderDetails VALUES ('O06', 'M01', 2, 'Tacos');
INSERT INTO OrderDetails VALUES ('O05', 'M01', 2, 'Margherita Pizza');
INSERT INTO OrderDetails VALUES ('O07', 'M07', 1, DEFAULT);
INSERT INTO OrderDetails VALUES ('O08', 'M08', 3, 'Steak');
INSERT INTO OrderDetails VALUES ('O08', 'M09', 1, 'Greek Salad');
INSERT INTO OrderDetails VALUES ('O10', 'M10', 2, 'Chocolate Cake');
INSERT INTO OrderDetails VALUES ('O11', 'M05', 3, 'BBQ Ribs');
INSERT INTO OrderDetails VALUES ('O12', 'M09', 2, 'Vegan Wrap');
INSERT INTO OrderDetails VALUES ('O13', 'M10', 4, DEFAULT);
INSERT INTO OrderDetails VALUES ('O14', 'M04', 1, DEFAULT);
INSERT INTO OrderDetails VALUES ('O11', 'M10', 3, 'BBQ Ribs');
INSERT INTO OrderDetails VALUES ('O12', 'M08', 2, 'Vegan Wrap');
INSERT INTO OrderDetails VALUES ('O13', 'M04', 4, DEFAULT);
INSERT INTO OrderDetails VALUES ('O14', 'M03', 1, DEFAULT);

INSERT INTO PaymentMethods VALUES ('P01','MayBank', 'Cash');
INSERT INTO PaymentMethods VALUES ('P02','MayBank', 'Bank Transfer');
INSERT INTO PaymentMethods VALUES ('P03','Techcombank','Credit/Debit Card');
INSERT INTO PaymentMethods VALUES ('P04','Tochngo','E-Wallet');
INSERT INTO PaymentMethods VALUES ('P05','Agribank','QR Code');
INSERT INTO PaymentMethods VALUES ('P06','Sacombank', 'Cryptocurrency');
INSERT INTO PaymentMethods VALUES ('P07','HelloBank', 'Mobile Payments');
INSERT INTO PaymentMethods VALUES ('P08','HelloBank', 'Visa');

INSERT INTO Payments VALUES ('O01', 45.50, 'P01', TO_DATE('2024-12-10','YYYY-MM-DD'));
INSERT INTO Payments VALUES ('O02', 22.75, 'P02', TO_DATE('2024-12-11', 'YYYY-MM-DD'));
INSERT INTO Payments VALUES ('O03', 35.00, 'P03', TO_DATE('2024-12-12', 'YYYY-MM-DD'));
INSERT INTO Payments VALUES ('O04', 50.25, 'P04', TO_DATE('2024-12-13', 'YYYY-MM-DD'));
INSERT INTO Payments VALUES ('O05', 28.50, 'P05', TO_DATE('2024-12-14', 'YYYY-MM-DD'));
INSERT INTO Payments VALUES ('O06', 18.75, 'P06', TO_DATE('2024-12-15', 'YYYY-MM-DD'));
INSERT INTO Payments VALUES ('O07', 65.50, 'P07', TO_DATE('2024-12-16', 'YYYY-MM-DD'));
INSERT INTO Payments VALUES ('O08', 42.00, 'P08', TO_DATE('2024-12-17', 'YYYY-MM-DD'));
INSERT INTO Payments VALUES ('O09', 37.25, 'P08', TO_DATE('2024-12-18', 'YYYY-MM-DD'));
INSERT INTO Payments VALUES ('O10', 80.50, 'P04', TO_DATE('2024-12-19', 'YYYY-MM-DD'));
INSERT INTO Payments VALUES ('O11', 25.75, 'P03', TO_DATE('2024-12-20', 'YYYY-MM-DD'));
INSERT INTO Payments VALUES ('O12', 47.00, 'P01', TO_DATE('2024-12-21', 'YYYY-MM-DD'));
INSERT INTO Payments VALUES ('O13', 53.25, 'P07', TO_DATE('2024-12-22', 'YYYY-MM-DD'));
INSERT INTO Payments VALUES ('O14', 35.00, 'P06', TO_DATE('2024-12-23', 'YYYY-MM-DD'));
INSERT INTO Payments VALUES ('O14', 4.50, 'P05', TO_DATE('2024-12-23', 'YYYY-MM-DD'));


INSERT INTO Ingredients VALUES ('I01', 'Beef Patty', 10, 'S01');
INSERT INTO Ingredients VALUES ('I02', 'Lettuce', 5, 'S02');
INSERT INTO Ingredients VALUES ('I03', 'Pasta', 15,'S03');
INSERT INTO Ingredients VALUES ('I04', 'Seaweed', 8,'S04');
INSERT INTO Ingredients VALUES ('I05', 'Tortilla', 20,'S05');
INSERT INTO Ingredients VALUES ('I06', 'Cheese', 25,'S06');
INSERT INTO Ingredients VALUES ('I07', 'Lobster', 5,'S07');
INSERT INTO Ingredients VALUES ('I08', 'Beef Steak', 10,'S08');
INSERT INTO Ingredients VALUES ('I09', 'Feta Cheese', 12,'S09');
INSERT INTO Ingredients VALUES ('I10', 'Cocoa Powder', 6,'S10');
INSERT INTO Ingredients VALUES ('I11', 'Pork Ribs', 8,'S04');
INSERT INTO Ingredients VALUES ('I12', 'Tofu', 15,'S08');
INSERT INTO Ingredients VALUES ('I13', 'Maple Syrup', 20,'S10');
INSERT INTO Ingredients VALUES ('I14', 'Avocado', 12,'S09');
INSERT INTO Ingredients VALUES ('I15', 'Pork', 12,'S05');

INSERT INTO IngredientList VALUES ('M01', 'I01', 11);
INSERT INTO IngredientList VALUES ('M02', 'I02', 10);
INSERT INTO IngredientList VALUES ('M03', 'I03', 8);
INSERT INTO IngredientList VALUES ('M04', 'I04', 7);
INSERT INTO IngredientList VALUES ('M05', 'I05', 2);
INSERT INTO IngredientList VALUES ('M06', 'I06', 3);
INSERT INTO IngredientList VALUES ('M07', 'I07', 5);
INSERT INTO IngredientList VALUES ('M08', 'I08', 4);
INSERT INTO IngredientList VALUES ('M09', 'I09', 6);
INSERT INTO IngredientList VALUES ('M10', 'I10', 10);
INSERT INTO IngredientList VALUES ('M10', 'I11', 14);
INSERT INTO IngredientList VALUES ('M10', 'I12', 18);
INSERT INTO IngredientList VALUES ('M09', 'I13', 20);
INSERT INTO IngredientList VALUES ('M08', 'I14', 25);
INSERT INTO IngredientList VALUES ('M08', 'I10', 38);
INSERT INTO IngredientList VALUES ('M08', 'I11', 14);


INSERT INTO Feedback VALUES ('F01', 'R10', 'C10', TO_DATE('2024-12-09','YYYY-MM-DD'),1, 'Amazing food and great service!');
INSERT INTO Feedback VALUES ('F02', 'R10', 'C02', TO_DATE('2024-12-10', 'YYYY-MM-DD'),2, 'Loved the ambiance and the menu.');
INSERT INTO Feedback VALUES ('F03', 'R10', 'C03', TO_DATE('2024-12-11', 'YYYY-MM-DD'),3, 'Quick delivery and tasty food.');
INSERT INTO Feedback VALUES ('F04', 'R01', 'C10', TO_DATE('2024-12-12', 'YYYY-MM-DD'),4, 'Friendly staff and cozy atmosphere.');
INSERT INTO Feedback VALUES ('F05', 'R08', 'C05', TO_DATE('2024-12-13', 'YYYY-MM-DD'),5, 'The desserts were exceptional.');
INSERT INTO Feedback VALUES ('F06', 'R09', 'C06', TO_DATE('2024-12-14', 'YYYY-MM-DD'),1, 'Had a wonderful time dining here.');
INSERT INTO Feedback VALUES ('F07', 'R01', 'C07', TO_DATE('2024-12-15', 'YYYY-MM-DD'),5, 'Reasonable prices and great portions.');
INSERT INTO Feedback VALUES ('F08', 'R05', 'C08', TO_DATE('2024-12-16', 'YYYY-MM-DD'),4, 'The steak was perfectly cooked.');
INSERT INTO Feedback VALUES ('F09', 'R06', 'C09', TO_DATE('2024-12-17', 'YYYY-MM-DD'),3, 'Impressive vegan options available.');
INSERT INTO Feedback VALUES ('F10', 'R01', 'C10', TO_DATE('2024-12-18', 'YYYY-MM-DD'),4, 'The sushi platter was delightful.');
INSERT INTO Feedback VALUES ('F11', 'R05', 'C10', TO_DATE('2024-12-19', 'YYYY-MM-DD'),3, 'Perfect place for a family dinner.');
INSERT INTO Feedback VALUES ('F12', 'R03', 'C10', TO_DATE('2024-12-20', 'YYYY-MM-DD'),2, 'The pizza was a bit too salty.');
INSERT INTO Feedback VALUES ('F13', 'R02', 'C09', TO_DATE('2024-12-21', 'YYYY-MM-DD'),1, 'Loved the presentation of dishes.');
INSERT INTO Feedback VALUES ('F14', 'R02', 'C05', TO_DATE('2024-12-22', 'YYYY-MM-DD'),3, 'Best pancakes I have ever had.');

SELECT*
FROM Restaurant;
SELECT*
FROM Suppliers;
SELECT*
FROM MenuItems;
SELECT*
FROM Customers;
SELECT*
FROM Employees;
SELECT*
FROM Orders;
SELECT*
FROM OrderDetails;
SELECT*
FROM PaymentMethods;
SELECT*
FROM Payments;
SELECT*
FROM Ingredients;
SELECT*
FROM IngredientList;
SELECT*
FROM Feedback;