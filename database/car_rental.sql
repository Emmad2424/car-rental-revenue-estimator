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
('Toyota Fortuner', 18000, 'Available'),
('Honda City', 5500, 'Available'),
('Suzuki Cultus', 4500, 'Available'),
('Suzuki Swift', 5000, 'Available'),
('Toyota Passo', 4500, 'Available'),
('Honda BR-V', 10000, 'Available'),
('Kia Picanto', 4000, 'Available'),
('MG HS', 14000, 'Available'),
('Changan Alsvin', 5500, 'Available'),
('Hyundai Elantra', 11000, 'Available'),
('Toyota Land Cruiser', 25000, 'Available'),
('Honda HR-V', 12000, 'Available'),
('Suzuki Wagon R', 3500, 'Available'),
('Toyota Corolla Altis', 8000, 'Available');

-- 5. Insert sample customers
INSERT INTO Customers (CustomerName, Phone, Email)
VALUES
('Abdullah Ahmed', '03011234567', 'abdullah@gmail.com'),
('Hassan Raza', '03021234567', 'hassan@gmail.com'),
('Ayesha Khan', '03031234567', 'ayesha@gmail.com'),
('Fatima Ali', '03041234567', 'fatima@gmail.com'),
('Zain Abbas', '03051234567', 'zain@gmail.com'),
('Danish Ahmed', '03121234567', 'danish@gmail.com'),
('Sana Malik', '03131234567', 'sana@gmail.com'),
('Omar Farooq', '03141234567', 'omar@gmail.com'),
('Saad Iqbal', '03151234567', 'saad@gmail.com'),
('Hina Shah', '03231234567', 'hina@gmail.com'),
('Usama Khan', '03241234567', 'usama@gmail.com'),
('Hammad Ali', '03251234567', 'hammad@gmail.com'),
('Maryam Ahmed', '03341234567', 'maryam@gmail.com'),
('Talha Raza', '03351234567', 'talha@gmail.com'),
('Adeel Hussain', '03461234567', 'adeel@gmail.com');

-- 6. Insert sample rentals
INSERT INTO Rentals
(CustomerID, CarID, RentalDays, TotalAmount)
VALUES
(1, 1, 5, 30000),
(2, 2, 3, 27000),
(3, 3, 2, 8000),
(4, 4, 4, 24000),
(5, 5, 2, 24000),
(6, 6, 3, 39000),
(7, 1, 4, 24000),
(8, 2, 5, 45000),
(9, 3, 3, 12000),
(10, 7, 2, 36000),

(11, 8, 4, 22000),
(12, 9, 5, 22500),
(13, 10, 3, 15000),
(14, 11, 2, 9000),
(15, 12, 4, 40000),
(16, 13, 3, 12000),
(17, 14, 2, 28000),
(18, 15, 5, 27500),
(19, 16, 3, 33000),
(20, 17, 2, 50000),

(1, 1, 2, 12000),
(2, 1, 4, 24000),
(3, 3, 5, 20000),
(4, 2, 2, 18000),
(5, 5, 4, 48000),
(6, 4, 3, 18000),
(7, 1, 6, 36000),
(8, 2, 3, 27000),
(9, 3, 4, 16000),
(10, 18, 3, 36000),

(11, 19, 5, 17500),
(12, 20, 2, 16000),
(13, 1, 3, 18000),
(14, 3, 6, 24000),
(15, 2, 4, 36000),
(16, 5, 2, 24000),
(17, 1, 5, 30000),
(18, 4, 3, 18000),
(19, 3, 2, 8000),
(20, 2, 5, 45000),

(1, 7, 3, 54000),
(2, 1, 4, 24000),
(3, 3, 2, 8000),
(4, 2, 6, 54000),
(5, 1, 3, 18000);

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
