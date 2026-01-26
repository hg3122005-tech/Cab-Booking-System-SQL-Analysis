-- TO SHOW THE LIST OF EXISTING DATABASES
SHOW DATABASES;
-- CREATE A NEW DATABASES 
CREATE DATABASE CAB;
SHOW DATABASES;
-- TO OPEN EXISTING DATABASE
USE CAB;
-- TO SHOW THE LIST OF EXISTING TABLE in
-- COLLEGE DATABASE
SHOW TABLES;
CREATE TABLE Customers (customer_id INT PRIMARY KEY,customer_name VARCHAR(50),phone VARCHAR(15),city VARCHAR(30),signup_date DATE);
-- SHOW THE LIST OF TABLE
SHOW TABLES;
INSERT INTO Customers VALUES(1, 'Amit Sharma', '9876543210', 'Delhi', '2023-01-10'),(2, 'Neha Verma', '9876501234', 'Mumbai', '2023-02-15'),(3, 'Rahul Mehta', '9988776655', 'Bangalore', '2023-03-05'),(4, 'Priya Singh', '9123456780', 'Pune', '2023-04-12'),(5, 'Karan Patel', '9012345678', 'Ahmedabad', '2023-05-20');
-- TO SHOW THE STRUCTURE OF EXISTING TABLE STUDENT
DESC Customers;
CREATE TABLE Drivers (driver_id INT PRIMARY KEY,driver_name VARCHAR(50),cab_type VARCHAR(20),rating DECIMAL(2,1),join_date DATE);
show tables;
INSERT INTO Drivers VALUES(101, 'Ramesh Kumar', 'Sedan', 4.5, '2022-06-01'),(102, 'Suresh Yadav', 'SUV', 3.8, '2022-08-15'),(103, 'Mahesh Rao', 'Hatchback', 2.9, '2023-01-20'),(104, 'Anil Gupta', 'Sedan', 4.2, '2023-03-10'),(105, 'Sunil Joshi', 'SUV', 3.0, '2023-04-25');
DESC Drivers;
SELECT * FROM Customers;
SELECT * FROM Drivers;
use CAB;
show tables;
CREATE TABLE Cabs (cab_id INT PRIMARY KEY,cab_number VARCHAR(20),cab_type VARCHAR(20),driver_id INT,FOREIGN KEY (driver_id) REFERENCES Drivers(driver_id));
show tables;
select * from Cabs;
INSERT INTO Cabs VALUES(201, 'DL01AB1234', 'Sedan', 101),(202, 'MH02CD5678', 'SUV', 102),(203, 'KA03EF9012', 'Hatchback', 103),(204, 'MH12GH3456', 'Sedan', 104),(205, 'GJ05IJ7890', 'SUV', 105);
select * from Cabs;
CREATE TABLE Bookings (booking_id INT PRIMARY KEY,customer_id INT,cab_id INT,booking_date DATE,pickup_location VARCHAR(50),drop_location VARCHAR(50),status VARCHAR(20),FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),FOREIGN KEY (cab_id) REFERENCES Cabs(cab_id));
INSERT INTO Bookings VALUES(301, 1, 201, '2024-01-05', 'Connaught Place', 'Airport', 'Completed'),(302, 2, 202, '2024-01-06', 'Andheri', 'Bandra', 'Completed'),(303, 3, 203, '2024-01-07', 'Whitefield', 'MG Road', 'Cancelled'),(304, 4, 204, '2024-01-08', 'Hinjewadi', 'Shivajinagar', 'Completed'),(305, 5, 205, '2024-01-09', 'Navrangpura', 'Satellite', 'Cancelled');
CREATE TABLE TripDetails (trip_id INT PRIMARY KEY,booking_id INT,distance_km DECIMAL(5,2),fare DECIMAL(8,2),trip_start TIME,trip_end TIME,FOREIGN KEY (booking_id) REFERENCES Bookings(booking_id));
INSERT INTO TripDetails VALUES(401, 301, 18.5, 550.00, '09:00', '09:45'),(402, 302, 12.0, 420.00, '10:30', '11:00'),(403, 303, 8.2, 0.00, '11:00', '11:20'),(404, 304, 15.6, 480.00, '18:00', '18:40'),(405, 305, 6.0, 0.00, '20:00', '20:15');
CREATE TABLE Feedback (feedback_id INT PRIMARY KEY,booking_id INT,rating INT,comments VARCHAR(100),FOREIGN KEY (booking_id) REFERENCES Bookings(booking_id));
INSERT INTO Feedback VALUES(501, 301, 5, 'Excellent ride'),(502, 302, 4, 'Good service'),(503, 304, 5, 'Very smooth journey');
SELECT c.customer_name, COUNT(b.booking_id) AS total_trips FROM Customers c JOIN Bookings b ON c.customer_id = b.customer_id WHERE b.status = 'Completed' GROUP BY c.customer_name ORDER BY total_trips DESC;
SELECT driver_name, rating FROM Drivers WHERE rating < 3;
SELECT SUM(fare) AS total_revenue FROM TripDetails;
SELECT pickup_location, drop_location, COUNT(*) AS total_trips
FROM Bookings GROUP BY pickup_location, drop_location ORDER BY total_trips DESC LIMIT 3;
SELECT customer_id,COUNT(CASE WHEN status = 'Cancelled' THEN 1 END) * 100.0 / COUNT(*) AS cancel_percent FROM Bookings GROUP BY customer_id HAVING cancel_percent > 30;
CREATE VIEW cab_booking_full_data AS SELECT b.booking_id,b.booking_date,b.status,c.customer_name,d.driver_name,d.cab_type,t.distance_km,t.fare,f.rating AS customer_rating FROM Bookings b JOIN Customers c ON b.customer_id = c.customer_id JOIN Cabs ca ON b.cab_id = ca.cab_id JOIN Drivers d ON ca.driver_id = d.driver_id LEFT JOIN TripDetails t ON b.booking_id = t.booking_id LEFT JOIN Feedback f ON b.booking_id = f.booking_id;
select * from cab_booking_full_data;
 USE CAB;



 


