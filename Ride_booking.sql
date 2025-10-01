CREATE DATABASE Ola;
USE Ola;

CREATE TABLE Ride_Booking (
    DATE DATE,
    TIME TIME,
    Booking_ID VARCHAR(100),
    Booking_Status VARCHAR(50),
    Customer_ID VARCHAR(50),
    Vehicle_Type VARCHAR(50),
    Pickup_Location VARCHAR(100),
    Drop_Location VARCHAR(100),
    V_TAT FLOAT, -- Vehicle Turnaround Time
    C_TAT FLOAT, -- Customer Turnaround Time
    Canceled_Rides_by_Customer VARCHAR(100),
    Canceled_Rides_by_Driver VARCHAR(100),
    Incomplete_Rides VARCHAR(10),
    Incomplete_Rides_Reason VARCHAR(100),
    Booking_Value INT,
    Payment_Method VARCHAR(100),
    Ride_Distance FLOAT,
    Driver_Ratings FLOAT,
    Customer_Rating FLOAT
);

LOAD DATA LOCAL INFILE 'C:/Users/alina/Downloads/Bookings.csv'
INTO TABLE Ride_Booking
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

SELECT * FROM ride_booking;

1. Retrieve ALL successful bookings:
SELECT * FROM ride_booking WHERE Booking_Status='Success';

2. Find the average ride distance FOR EACH vehicle TYPE:
SELECT Vehicle_Type, AVG(Ride_Distance)AS Ride_Distance
FROM Ride_Booking
GROUP BY Vehicle_Type;

3. Get the total number of cancelled rides BY customers:
SELECT COUNT(*) FROM ride_booking
WHERE Booking_status='Canceled by Customer';

4. LIST the top 5 customers who booked the highest number of rides:
SELECT Customer_id, COUNT(Booking_ID)AS total_sales FROM ride_booking
GROUP BY customer_id
ORDER BY total_sales DESC
LIMIT 5;

5. Get the number of rides cancelled BY drivers due TO personal AND car-related issues:
SELECT COUNT(*)FROM ride_booking
WHERE canceled_rides_by_driver='Personal & Car related issue';

6. Find the maximum AND minimum driver ratings FOR Prime Sedan bookings:
SELECT MAX(Driver_Ratings) AS max_rating, MIN(Driver_Ratings)AS min_rating FROM ride_booking
WHERE vehicle_type ='prime sedan';

7. Retrieve ALL rides WHERE payment was made USING UPI:
SELECT * FROM ride_booking 
WHERE payment_method='UPI';

8. Find the average customer rating per vehicle TYPE:
SELECT vehicle_type, AVG(Customer_rating)AS Customer_Rating FROM ride_booking
GROUP BY vehicle_type;

9. Calculate the total booking VALUE of rides completed successfully:
SELECT SUM(booking_value) FROM ride_booking;
WHERE booking_status='success';

10. LIST ALL incomplete rides along WITH the reason:
SELECT incomplete_rides, incomplete_rides_reason FROM ride_booking
WHERE incomplete_rides='yes';