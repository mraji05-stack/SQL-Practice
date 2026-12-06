
   CREATE DATABASE automobile;

USE automobile;

CREATE TABLE customers_info (
    cus_id int primary key,
    cus_name varchar(50) not null,
    cus_phone varchar (30),
    cus_email varchar (30),
    cus_city varchar (50))

INSERT INTO customers_info values
(001,"Arun Kumar","90068686001","arun@example.com","Chennai"),
INSERT INTO customers_info 
values(002,"Priya Sharma","9005868702","priya@gmail.com","Bangalore"),
(003,"Rahul Verma","9066970003","rahul@gmail.com","Chennai"),
(004,"Divya Raj","90096854004","divya@gmail.com","Hydrabad");
INSERT INTO customers_info 
values (005,"Rajeshwari M","9678634777","mraji56@gmail.com","Bangalore");

select * from customers_info

CREATE TABLE vehicles_info (
    veh_id INT Primary key,
    cus_id INT not null,
    veh_number varchar(20) unique,
    veh_brand varchar(50),
    veh_model varchar(50),
    veh_type varchar(30),
    FOREIGN KEY (cus_id) REFERENCES customers_info(cus_id)
    )
INSERT INTO vehicles_info VALUES
(101, 001, 'TN01AB1234', 'Hyundai', 'Creta', 'SUV'),
(102, 002, 'KA03CD5678', 'Honda', 'City', 'Sedan'),
(103, 001, 'TN02EF2345', 'Maruti Suzuki', 'Swift', 'Hatchback'),
(104, 003, 'TN38GH6789', 'Tata', 'Nexon', 'SUV'),
(106, 002, 'KA05KL7890', 'Kia', 'Seltos', 'SUV'),
(107,004,'HY03TH7592','Skoda','Kushak','SUV')

select * from vehicles_info   
   
   create table mechanics_info (
    mec_id INT primary key,
    mec_name varchar(100) not null,
    mec_spec varchar(50),
    mec_exp Int,
    mec_phone Varchar (15)
    )
    INSERT INTO mechanics_info VALUES
(201, 'Rajesh Kumar', 'Engine Repair', 12, '8000000001'),
(202, 'Manoj S', 'Paint and dent service', 4, '8000000002'),
(203, 'Senthil Kumar', 'General Service', 5, '8000000003'),
(204, 'Prakash R', 'Brake Repair', 6, '8000000004'),
(205, 'Dinesh Babu', 'AC Repair', 9, '8000000005');

select*from Mechanics_info;
    
    CREATE TABLE service_info (
    ser_id int primary key,
    veh_id int not null,
    mec_id Int not null,
    ser_date date,
    ser_type varchar(30),
    ser_prob_desc varchar (100),
    ser_cost decimal(10,2),
    ser_status varchar(30),
    FOREIGN KEY (veh_id)
        REFERENCES vehicles_info(veh_id),
    FOREIGN KEY (mec_id)
        REFERENCES mechanics_info(mec_id)
);

Insert Into service_info values
(301, 101,205, '2026-03-25', 'AC Repair',
'Not cooling', 15000.00, 'In Progress'),

(302, 103, 203, '2026-04-02', 'General Service',
'Routine maintenance', 1300.00, 'Completed'),

(303, 102, 201, '2026-04-05', 'Engine Repair',
'Engine performance issue', 11000.00, 'In Progress'),

(304, 104, 204, '2026-04-08', 'Brake Repair',
'Brake noise', 3500.00, 'Pending'),

(305, 103, 203, '2026-04-10', 'General Service',
'Clutch adjustment', 1800.00, 'Completed'),

(306, 106, 203, '2026-04-12', 'General Service',
'Routine maintenance', 3200.00, 'Cancelled');

SELECT*FROM service_info

---Display customer names along with their vehicle numbers (without Join)--

select (select cus_name from customers_info as c where c.cus_id=v.cus_id) as customer_name, veh_number from vehicles_info as v;

---Display customer names along with their vehicle numbers (Using Joins)--

Select c.cus_name,v.veh_number from customers_info c
inner join vehicles_info v on v.cus_id=c.cus_id;

--Display vehicle number, brand, model and customer name (without join)---

select (select cus_name from customers_info as c where c.cus_id=v.cus_id) as customer_name, veh_number,veh_brand,veh_model from vehicles_info as v;

--Display vehicle number, brand, model and customer name (using join)---

Select c.cus_name,v.veh_number,veh_brand,veh_model from customers_info c
inner join vehicles_info v on v.cus_id=c.cus_id;

----Display all service records with vehicle numbers---
Select s.*,
       (select v.veh_number
        from vehicles_info v
        where v.veh_id = s.veh_id) as Vehicle_Number
from service_info s;

----Display all service records with vehicle numbers(using Joins)---
Select s.*,v.veh_number from service_info s
left join vehicles_info v on v.veh_id=s.veh_id;

---Display mechanic names along with their service records---
Select m.mec_name,s.* from service_info s
left join mechanics_info m on m.mec_id=s.mec_id;

----Display customer name,vehicle number and service cost---
select c.cus_name, v.veh_number, s.ser_cost
from customers_info c
join vehicles_info v
on c.cus_id = v.cus_id
join service_info s
join v.veh_id = s.veh_id;

---Display customer name, vehicle number, mechanic name and service type---
select c.cus_name, v.veh_number, m.mec_name,s.ser_type,s.ser_date
from customers_info c
join vehicles_info v
on c.cus_id = v.cus_id
join service_info s
on v.veh_id = s.veh_id

---Display customer name, vehicle brand, service date and service cost---
select c.cus_name, v.veh_brand,s.ser_date,s.ser_cost
from customers_info c
join vehicles_info v
on c.cus_id = v.cus_id
join service_info s
ON v.veh_id = s.veh_id
join mechanics_info m
on m.mec_id=s.mec_id

---Display all service details including customer, vehicle and mechanic information---

select s.*,c.cus_name,v.veh_number,m.mec_name
from customers_info c
join vehicles_info v
on c.cus_id = v.cus_id
left join service_info s
ON v.veh_id = s.veh_id
join mechanics_info m
on m.mec_id=s.mec_id

---Display customers who have received engine repair service---
SELECT c.cus_name,v.veh_number
from customers_info c
join vehicles_info v
ON c.cus_id = v.cus_id
join service_info s
on v.veh_id = s.veh_id
Where s.ser_type = "Engine Repair";

Display all customers including customers who don't own any vehicle.
SELECT c.cus_name, veh_number,v.veh_brand,v.veh_type
from customers_info c
left join vehicles_info v
ON c.cus_id = v.cus_id

---Display all vehicles including vehicles that have never been serviced---

SELECT DISTINCT v.veh_id,v.veh_number,s.ser_type,s.ser_type
FROM vehicles_info v
left join service_info s
on v.veh_id = s.veh_id

---Find mechanics who have not handled any service---

SELECT m.mec_id,m.mec_name,s.ser_id,s.ser_type,s.ser_date
FROM mechanics_info m
left join service_info s
on m.mec_id = s.mec_id
where s.ser_id is NULL

----Display customers who have never given their vehicles for service (assuming the customer who doesn't have vehicle)----

select c.cus_name,v.veh_number,s.ser_type
from customers_info c
left join vehicles_info v
on c.cus_id = v.cus_id
Left join service_info s
On v.veh_id = s.veh_id
Where s.ser_id is Null

----Find the total number of vehicles owned by each customer----
Select c.cus_id,c.cus_name,count(veh_id) as Total_Vehicle
from customers_info c 
left join vehicles_info v
on c.cus_id=v.cus_id
group by c.cus_id 

----Find the total service records handled by each mechanic----

Select m.mec_name,count(s.mec_id) as Total_service
from mechanics_info m 
left join service_info s
on m.mec_id=s.mec_id
group by m.mec_id

---Calculate the total service cost spent by each customer( assuming only customer ser_status shows as 'completed')---
select c.cus_id,c.cus_name, sum(s.ser_cost) as total_spent
from customers_info c
join vehicles_info v
on c.cus_id = v.cus_id
join service_info s
ON v.veh_id = s.veh_id
where s.status = 'Completed'
group by c.cus_id

---Find the mechanic who handled the highest number of services---
Select m.mec_name,count(s.mec_id) as Max_service 
from mechanics_info m 
left join service_info s
on m.mec_id=s.mec_id
group by m.mec_id 
order by Max_service DESC Limit 1

select*from service_info

---Find customers who have spent more than ₹5,000 on servicing----

select c.cus_id,c.cus_name, sum(s.ser_cost) as total_spent
from customers_info c
join vehicles_info v
on c.cus_id = v.cus_id
join service_info s
ON v.veh_id = s.veh_id
group by c.cus_id having sum(s.ser_cost)>5000

----Find the most frequently performed service type---
select ser_type, count(ser_type) total_service_taken from service_info
group by ser_type order by count(ser_type) DESC limit 1
