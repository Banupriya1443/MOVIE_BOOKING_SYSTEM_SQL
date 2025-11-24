CREATE DATABASE IF NOT EXISTS movie_booking;
USE movie_booking;

SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS Payments;
DROP TABLE IF EXISTS Bookings;
DROP TABLE IF EXISTS Customers;
DROP TABLE IF EXISTS Shows;
DROP TABLE IF EXISTS Theatres;
DROP TABLE IF EXISTS Movies;

SET FOREIGN_KEY_CHECKS = 1;

-- Movies table
CREATE TABLE Movies (
    MovieID INT PRIMARY KEY AUTO_INCREMENT,
    Title VARCHAR(100) NOT NULL,
    Genre VARCHAR(50),
    Languagee VARCHAR(50),
    Duration INT,
    ReleaseDate DATE
);

-- Theatres table
CREATE TABLE Theatres (
    TheatreId INT PRIMARY KEY AUTO_INCREMENT,
    Namee VARCHAR(100) NOT NULL,
    City VARCHAR(150),
    Seats INT
);

-- Shows table
CREATE TABLE Shows (
    ShowId INT PRIMARY KEY AUTO_INCREMENT,
    MovieId INT,
    TheatreId INT,
    ShowDate DATE,
    ShowTime TIME,
    TicketPrice INT,
    FOREIGN KEY (MovieId) REFERENCES Movies(MovieID),
    FOREIGN KEY (TheatreId) REFERENCES Theatres(TheatreId)
);

-- Customers table
CREATE TABLE Customers (
    CustomerId INT PRIMARY KEY AUTO_INCREMENT,
    Namee VARCHAR(100) NOT NULL,
    Email VARCHAR(120) UNIQUE,
    City VARCHAR(15),
    JoinDate VARCHAR(10)
);

-- Bookings table
CREATE TABLE Bookings (
    BookingId INT PRIMARY KEY AUTO_INCREMENT,
    CustomerId INT,
    ShowId INT,
    SeatsBooked INT,
    BookingDate DATETIME,
    FOREIGN KEY (CustomerId) REFERENCES Customers(CustomerId),
    FOREIGN KEY (ShowId) REFERENCES Shows(ShowId)
);

-- Payments table
CREATE TABLE Payments (
    PaymentId INT PRIMARY KEY AUTO_INCREMENT,
    BookingId INT,
    PaymentMethod VARCHAR(50),
    Amount DECIMAL(10,2),
    Statuss VARCHAR(20),
    FOREIGN KEY (BookingId) REFERENCES Bookings(BookingId)
);
