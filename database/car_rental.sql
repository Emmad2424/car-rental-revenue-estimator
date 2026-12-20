
CREATE DATABASE IF NOT EXISTS CarRentalDB;

USE CarRentalDB;

-- 1. Create Cars table
CREATE TABLE Cars (
    CarID INT AUTO_INCREMENT PRIMARY KEY,
    CarName VARCHAR(100),
    DailyRate DECIMAL(10,2),
    Availability VARCHAR(20)
);

-- 2. Create Customers table
CREATE TABLE Customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerName VARCHAR(100),
    Phone VARCHAR(20),
    Email VARCHAR(100)
);

-- 3. Create Rentals table
CREATE TABLE Rentals (
    RentalID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT,
    CarID INT,
    RentalDays INT,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (CarID) REFERENCES Cars(CarID)
);

-- 4. Insert sample cars
INSERT INTO Cars (CarName, DailyRate, Availability)
VALUES
('Toyota Corolla', 6000, 'Available'),
('Honda Civic', 9000, 'Available'),
('Suzuki Alto', 4000, 'Available'),
('Toyota Yaris', 6000, 'Available'),
('Kia Sportage', 12000, 'Available'),
('Hyundai Tucson', 13000, 'Available');

-- 5. Insert sample customers
INSERT INTO Customers (CustomerName, Phone, Email)
VALUES
('Ali Ahmed', '03001234567', 'ali@gmail.com'),
('Ahmed Khan', '03111234567', 'ahmed@gmail.com'),
('Usman Malik', '03221234567', 'usman@gmail.com'),
('Hamza Asif', '03331234567', 'hamza@gmail.com'),
('Bilal Hussain', '03451234567', 'bilal@gmail.com');

-- 6. Insert sample rentals
INSERT INTO Rentals (CustomerID, CarID, RentalDays, TotalAmount)
VALUES
(1, 1, 3, 18000),
(2, 2, 2, 18000),
(3, 3, 4, 16000),
(4, 1, 2, 12000),
(5, 5, 3, 36000);

-- 7. Calculate revenue per car
SELECT Cars.CarName,
       SUM(Rentals.TotalAmount) AS TotalRevenue
FROM Cars
INNER JOIN Rentals
ON Cars.CarID = Rentals.CarID
GROUP BY Cars.CarID, Cars.CarName;

-- 8. Find frequently rented cars
SELECT Cars.CarName,
       COUNT(Rentals.RentalID) AS TimesRented
FROM Cars
INNER JOIN Rentals
ON Cars.CarID = Rentals.CarID
GROUP BY Cars.CarID, Cars.CarName
ORDER BY TimesRented DESC;

-- 9. Calculate total project revenue
SELECT SUM(TotalAmount) AS TotalProjectRevenue
FROM Rentals;
