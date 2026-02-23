create database ola;
use ola;
select * from bookings;

-- 1 Retrive all successful bookings:
create view Successful_Bookings as
select * from bookings
where booking_status = 'Success'; 

-- 1 Retrive all successful bookings:
select * from Successful_Bookings;


-- 2. Find the average ride distance for each vehicle type:
create view  ride_distance_for_each_vehicle as
select vehicle_type, avg(Ride_Distance) as avg_distance 
from bookings
group by Vehicle_Type;

-- 2. Find the average ride distance for each vehicle type:
select * from ride_distance_for_each_vehicle;


-- 3. Get the total number of canceled rides by customers:
select count(*) from Bookings
where Booking_status = 'Canceled by Customer';

SELECT DISTINCT Booking_Status FROM bookings;

create OR REPLACE view canceled_rides_by_customers as 
SELECT Booking_Status, COUNT(Booking_Status) AS total_bookings 
FROM bookings
GROUP BY Booking_Status;


-- 3. Get the total number of canceled rides by customers:
select * from canceled_rides_by_customers;


-- 4. List the top 5  customers who booked the highest number of rides:
create view Top_5_Customers as
select Customer_ID, count(Booking_ID) as total_rides
from bookings
group by Customer_ID
order by total_rides Desc limit 5;

-- 4. List the top 5  customers who booked the highest number of rides:
select * from Top_5_Customers;


-- 5. Get the total number of rides canceled by drivers due to personal and car-related issues:
create view Rides_Canceled_by_Drivers_P_C_Issues as 
select count(*) from bookings
where Canceled_Rides_by_driver = 'Personal & Car related issue';

-- 5. Get the total number of rides canceled by drivers due to personal and car-related issues:
select * from Rides_Canceled_by_Drivers_P_C_Issues;


-- 6. Find the maximum and minimum driver ratings for Prime sedan bookings;
create or replace view Max_Min_Driver_Rating as
select Vehicle_Type ,max(Driver_Ratings) as max_rating,
min(Driver_Ratings) as min_rating
from bookings 
where vehicle_Type = 'Prime Sedan';

-- 6. Find the maximum and minimum driver ratings for Prime sedan bookings;
select * from Max_Min_Driver_Rating;


-- 7. Retrive all rides where payment was made using UPI:
create view UPI_Payment as 
select * from bookings
where Payment_Method ='UPI';

-- 7. Retrive all rides where payment was made using UPI:
select * from UPI_Payment;


-- 8. Find the average customer rating per vehicle type:
create view AVG_Cust_Rating as
select Vehicle_Type,avg(Customer_Rating) as avg_customer_rating
from bookings
group by vehicle_Type;

-- 8. Find the average customer rating per vehicle type:
select * from AVG_Cust_Rating;


-- 9. Calculate the total booking value of rides completed successfully:
create view  Total_Successful_Ride_Value as
select sum(Booking_Value) as total_successful_ride_value
from bookings 
where Booking_Status = 'Success';

-- 9. Calculate the total booking value of rides completed successfully:
select * from Total_Successful_Ride_Value;


-- 10. List all incomplete rides along with the reason:  
create view  Incomplete_Rides_Reason as
select Booking_ID, Incomplete_Rides_reason
from bookings
where Incomplete_Rides = 'Yes';

-- 10. List all incomplete rides along with the reason:  
select * from Incomplete_Rides_Reason;


# count total incomplete rides and complete rides 
SELECT
    SUM(CASE WHEN Incomplete_Rides = 'No' THEN 1 ELSE 0 END) AS completeRides,
    SUM(CASE WHEN Incomplete_Rides = 'Yes' THEN 1 ELSE 0 END) AS incompleteRides
FROM Bookings;
