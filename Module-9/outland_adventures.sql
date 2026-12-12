DROP DATABASE IF EXISTS outland_adventures;
CREATE DATABASE outland_adventures;

USE outland_adventures;

CREATE TABLE Roles (
    Role_ID INT AUTO_INCREMENT PRIMARY KEY,
    Role_Name VARCHAR(50)
);

CREATE TABLE Customers (
    Customer_ID INT AUTO_INCREMENT PRIMARY KEY,
    First_Name VARCHAR(25),
    Last_Name VARCHAR(25),
    Email VARCHAR(50),
    Has_Visa BOOLEAN,
    Has_Inoculation BOOLEAN
);

CREATE TABLE Address (
    Address_ID INT AUTO_INCREMENT PRIMARY KEY,
    Street VARCHAR(50),
    City VARCHAR(25),
    State VARCHAR(20),
    Country VARCHAR(50),
    Customer_ID INT,
    FOREIGN KEY (Customer_ID)
        REFERENCES Customers(Customer_ID)
);

CREATE TABLE Locations (
    Location_ID INT AUTO_INCREMENT PRIMARY KEY,
    Location_Name VARCHAR(50),
    Visa_Required BOOLEAN,
    Inoculation_Required BOOLEAN
);

CREATE TABLE Categories (
    Category_ID INT AUTO_INCREMENT PRIMARY KEY,
    Category_Name VARCHAR(50)
);

CREATE TABLE Employees (
    Employee_ID INT AUTO_INCREMENT PRIMARY KEY,
    First_Name VARCHAR(25),
    Last_Name VARCHAR(25),
    Role_ID INT,
    FOREIGN KEY (Role_ID)
        REFERENCES Roles(Role_ID)
);

CREATE TABLE Trips (
    Trip_ID INT AUTO_INCREMENT PRIMARY KEY,
    Departure_Date DATE,
    Return_Date DATE,
    Airfare_Info VARCHAR(100),
    Location_ID INT,
    Employee_ID INT,
    FOREIGN KEY (Location_ID)
        REFERENCES Locations(Location_ID),
    FOREIGN KEY (Employee_ID)
        REFERENCES Employees(Employee_ID)
);

CREATE TABLE Bookings (
    Booking_ID INT AUTO_INCREMENT PRIMARY KEY,
    Booking_Date DATE,
    Customer_ID INT,
    Trip_ID INT,
    FOREIGN KEY (Customer_ID)
        REFERENCES Customers(Customer_ID),
    FOREIGN KEY (Trip_ID)
        REFERENCES Trips(Trip_ID)
);

CREATE TABLE Equipment (
    Equipment_ID INT AUTO_INCREMENT PRIMARY KEY,
    Equipment_Name VARCHAR(50),
    Equipment_Description VARCHAR(100),
    Quantity INT,
    Purchase_Date DATE,
    Equipment_Condition VARCHAR(20),
    Category_ID INT,
    FOREIGN KEY (Category_ID)
        REFERENCES Categories(Category_ID)
);

CREATE TABLE Equipment_Rentals (
    Rental_ID INT AUTO_INCREMENT PRIMARY KEY,
    Rental_Quantity INT,
    Booking_ID INT,
    Equipment_ID INT,
    FOREIGN KEY (Booking_ID)
        REFERENCES Bookings(Booking_ID),
    FOREIGN KEY (Equipment_ID)
        REFERENCES Equipment(Equipment_ID)
);

CREATE TABLE Equipment_Sales (
    Sale_ID INT AUTO_INCREMENT PRIMARY KEY,
    Sale_Quantity INT,
    Sale_Date DATE,
    Customer_ID INT,
    Equipment_ID INT,
    FOREIGN KEY (Customer_ID)
        REFERENCES Customers(Customer_ID),
    FOREIGN KEY (Equipment_ID)
        REFERENCES Equipment(Equipment_ID)
);
INSERT INTO Customers (First_Name, Last_Name, Email, Has_Visa, Has_Inoculation)
VALUES('Michael', 'Gordon', 'migordon@my365.bellevue.edu', False, False),
('Michael', 'Benko', 'mbenko@my365.bellevue.edu', False, False),
('Jacob', 'Richman', 'jrichman@my365.bellevue.edu', False, False);
 
INSERT INTO Roles (Role_Name)
VALUES('admin'),
('guide'),
('marketing'),
('supply_manager'),
('website_developer');
 
INSERT INTO Address (Customer_ID, Street, City, State, Country)
VALUES (1, 'This Street', 'Phoenix', 'Arizona', 'United States of America'),
(2, 'That Street', 'Boston', 'Massachusetts', 'United States of America'),
(3, 'The Other Street', 'Tampa Bay', 'Florida', 'United States of America');
 
INSERT INTO Locations (Location_Name, Visa_Required, Inoculation_Required)
VALUES ('Africa', True, True),
('Asia', True, False),
('Southern Europe', False, False);
 
INSERT INTO Categories (Category_Name)
VALUES ('Clothing'),
('Storage'),
('Navigation'),
('Safety'),
('Tools');
 
INSERT INTO Employees (First_Name, Last_Name, Role_ID)
VALUES ('Blythe', 'Timmerson', 1),
('Jim', 'Ford', 1),
('John', 'MacNell', 2),
('D.B.', 'Marland', 2),
('Anita', 'Gallegos', 3),
('Dimitrios', 'Stravopolous', 4),
('Mei', 'Wong', 5);
 
INSERT INTO Trips (Departure_Date, Return_Date, Airfare_info, Location_ID, Employee_ID)
VALUES ('2027-02-01', '2027-03-15', 'Delta flight 2658', 1, 3),
('2026-05-14', '2026-07-26', 'Delta flight 1117', 2, 4),
('2026-12-24', '2027-02-22', 'Delta flight 2341', 3, 3);
 
INSERT INTO Bookings (Booking_Date, Customer_ID, Trip_ID)
VALUES ('2026-09-22', 1, 3),
('2026-02-01', 2, 2),
('2025-05-15', 3, 1);
 
INSERT INTO Equipment (Equipment_Name, Equipment_Description, Quantity, Purchase_Date, Equipment_Condition, Category_ID)
VALUES ('Tent', 'Basic Tent', 5, '2025-05-05', 'Fair', 2),
('Compass', 'Navigation Compass', 500, '2000-01-01', 'New', 3),
('First-Aid Kit', 'Complete First-Aid Kit', 40, '2026-05-25', 'New', 4),
('Shovel', 'Epic Camping Shovel', 2, '1999-05-05', 'Poor', 5);
 
INSERT INTO Equipment_Rentals (Rental_Quantity, Booking_ID, Equipment_ID)
VALUES (1, 1, 1),
(1, 1, 4),
(5, 2, 2),
(2, 3, 3);
 
INSERT INTO Equipment_Sales (Sale_Quantity, Sale_Date, Customer_ID, Equipment_ID)
VALUES (1, '2026-05-15', 1, 2),
(1, '2026-01-01', 2, 4);