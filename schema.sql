CREATE DATABASE IF NOT EXISTS CarParkingDB;
USE CarParkingDB;

CREATE TABLE Users (
    UserID INT PRIMARY KEY AUTO_INCREMENT,
    Username VARCHAR(50) NOT NULL UNIQUE,
    PasswordHash VARCHAR(255) NOT NULL,
    Name VARCHAR(100) NOT NULL,
    Role ENUM('admin', 'attendant') NOT NULL DEFAULT 'attendant'
);

CREATE TABLE ParkingSlots (
    SlotID INT PRIMARY KEY AUTO_INCREMENT,
    SlotNumber VARCHAR(10) NOT NULL UNIQUE,
    Type ENUM('standard', 'VIP', 'reserved', 'disabled') NOT NULL,
    Zone VARCHAR(20) NOT NULL,
    Floor VARCHAR(10) NOT NULL DEFAULT 'G',
    Status ENUM('available', 'occupied') NOT NULL DEFAULT 'available'
);

CREATE TABLE Vehicles (
    VehicleID INT PRIMARY KEY AUTO_INCREMENT,
    LicensePlate VARCHAR(20) NOT NULL UNIQUE,
    Type ENUM('car', 'bike', 'van', 'truck') NOT NULL,
    OwnerName VARCHAR(100) NOT NULL,
    Contact VARCHAR(20) NULL
);

CREATE TABLE FeeStructure (
    FeeID INT PRIMARY KEY AUTO_INCREMENT,
    SlotType ENUM('standard', 'VIP', 'reserved', 'disabled') NOT NULL UNIQUE,
    RatePerHour DECIMAL(8,2) NOT NULL,
    MinCharge DECIMAL(8,2) NOT NULL DEFAULT 0.00
);

CREATE TABLE ParkingRecords (
    RecordID INT PRIMARY KEY AUTO_INCREMENT,
    VehicleID INT NOT NULL,
    SlotID INT NOT NULL,
    UserID INT NOT NULL,
    EntryTime DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ExitTime DATETIME NULL,
    Duration DECIMAL(8,2) NULL,
    Fee DECIMAL(8,2) NULL,
    PaymentStatus ENUM('unpaid', 'paid') NOT NULL DEFAULT 'unpaid',
    FOREIGN KEY (VehicleID) REFERENCES Vehicles(VehicleID),
    FOREIGN KEY (SlotID) REFERENCES ParkingSlots(SlotID),
    FOREIGN KEY (UserID) REFERENCES Users(UserID)
);

USE CarParkingDB;

ALTER TABLE ParkingRecords 
ADD COLUMN FeeID INT NOT NULL AFTER UserID,
ADD FOREIGN KEY (FeeID) REFERENCES FeeStructure(FeeID);