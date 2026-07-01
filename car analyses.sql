
create database  cars;
use cars ;
 create table plants (    
 plant_id int primary key ,
 plant_name varchar(45),
 location char(70) ,                    ## tables creation 
 capacity_per_day int(45)
 ); 
                                                 
create table models  (
model_id int primary key ,
model_name varchar(35),
segment char(25),
launch_year timestamp ,
base_price decimal(46)
);


create table production (
production_id int primary key,
plant_id  int ,
model_id int,
production_date timestamp ,
units_produced int(78) not null ,
foreign key (plant_id ) references plants(plant_id),
FOREIGN KEY (model_id ) references models(model_id) 
);


create table manufacturing (  
defect_id  int primary key ,
production_id  int,
defect_type char(67) ,
defect_count int(45),
foreign key (production_id ) references production (production_id )  
);
 create table sales (
  sale_id  int primary key ,
  model_id int ,
  sales_date  timestamp ,
  units_solds int(87),
  revenue decimal(50) ,
foreign key (model_id )references models(model_id) );


create table defects (
defect_id int primary key  ,
production_id  int,
defect_type  varchar(45), 
defect_count int(56) ,
 foreign key (production_id) references production (production_id)  ); 
 
show columns from plants;
show columns from manufacturing;
show  columns  from  defects ;
show columns from production;
show columns from models;
show columns from sales;


INSERT INTO plants (plant_id, plant_name, location, capacity_per_day) VALUES
(1, 'Delhi Assembly Plant', 'Delhi', 500),
(2, 'Pune Manufacturing Hub', 'Pune', 650),
(3, 'Chennai Auto Works', 'Chennai', 700),
(4, 'Gurgaon Motors', 'Gurgaon', 550),
(5, 'Ahmedabad Plant', 'Ahmedabad', 480),
(6, 'Hyderabad Auto Unit', 'Hyderabad', 520),
(7, 'Bangalore Auto Park', 'Bangalore', 600),
(8, 'Noida Vehicle Works', 'Noida', 450),
(9, 'Jaipur Production Center', 'Jaipur', 420),
(10, 'Indore Auto Line', 'Indore', 410),
(11, 'Nagpur Motors', 'Nagpur', 390),
(12, 'Surat Assembly Unit', 'Surat', 430),
(13, 'Vadodara Auto Works', 'Vadodara', 440),
(14, 'Coimbatore Plant', 'Coimbatore', 470),
(15, 'Madurai Auto Hub', 'Madurai', 400),
(16, 'Trichy Production Unit', 'Trichy', 380),
(17, 'Lucknow Auto Plant', 'Lucknow', 460),
(18, 'Kanpur Motor Works', 'Kanpur', 410),
(19, 'Patna Auto Unit', 'Patna', 370),
(20, 'Ranchi Vehicle Plant', 'Ranchi', 360),
(21, 'Bhopal Assembly Line', 'Bhopal', 430),
(22, 'Raipur Auto Works', 'Raipur', 390),
(23, 'Jabalpur Motor Unit', 'Jabalpur', 340),
(24, 'Udaipur Auto Plant', 'Udaipur', 320),
(25, 'Kota Vehicle Unit', 'Kota', 350);


INSERT INTO models (model_id, model_name, segment, launch_year, base_price) VALUES
(1, 'SwiftX', 'Hatchback', '2019-01-01', 650000),
(2, 'CityPro', 'Sedan', '2018-01-01', 950000),
(3, 'Ranger SUV', 'SUV', '2020-01-01', 1450000),
(4, 'EcoMini', 'Hatchback', '2021-01-01', 550000),
(5, 'Urban Sedan', 'Sedan', '2019-01-01', 880000),
(6, 'MountainX', 'SUV', '2022-01-01', 1650000),
(7, 'Flash EV', 'Hatchback', '2023-01-01', 1200000),
(8, 'Cruiser LX', 'Sedan', '2020-01-01', 1100000),
(9, 'RoadKing', 'SUV', '2018-01-01', 1750000),
(10, 'LiteDrive', 'Hatchback', '2021-01-01', 600000),
(11, 'Prime Sedan', 'Sedan', '2022-01-01', 980000),
(12, 'StormRider', 'SUV', '2023-01-01', 1850000),
(13, 'EcoRide', 'Hatchback', '2017-01-01', 520000),
(14, 'Elite Sedan', 'Sedan', '2019-01-01', 1020000),
(15, 'DesertX', 'SUV', '2020-01-01', 1580000),
(16, 'Spark Mini', 'Hatchback', '2022-01-01', 580000),
(17, 'Metro Sedan', 'Sedan', '2021-01-01', 920000),
(18, 'HillMaster', 'SUV', '2019-01-01', 1680000),
(19, 'Volt EV', 'Hatchback', '2023-01-01', 1350000),
(20, 'Signature Sedan', 'Sedan', '2020-01-01', 1080000),
(21, 'TrailBlazer', 'SUV', '2022-01-01', 1780000),
(22, 'Urban Mini', 'Hatchback', '2018-01-01', 540000),
(23, 'Neo Sedan', 'Sedan', '2023-01-01', 990000),
(24, 'SkyRider', 'SUV', '2021-01-01', 1720000),
(25, 'Green EV', 'Hatchback', '2024-01-01', 1400000);

INSERT INTO production (production_id, plant_id, model_id, production_date, units_produced) VALUES
(1, 1, 1, '2024-01-05 08:30:00', 120),
(2, 2, 3, '2024-01-06 09:00:00', 150),
(3, 3, 2, '2024-01-07 10:15:00', 140),
(4, 4, 5, '2024-01-08 08:45:00', 110),
(5, 5, 4, '2024-01-09 09:30:00', 130),
(6, 6, 6, '2024-01-10 10:00:00', 160),
(7, 7, 8, '2024-01-11 08:20:00', 125),
(8, 8, 7, '2024-01-12 09:10:00', 145),
(9, 9, 9, '2024-01-13 10:30:00', 155),
(10, 10, 10, '2024-01-14 08:40:00', 115),
(11, 1, 11, '2024-02-01 09:00:00', 135),
(12, 2, 12, '2024-02-02 10:10:00', 165),
(13, 3, 13, '2024-02-03 08:50:00', 105),
(14, 4, 14, '2024-02-04 09:40:00', 128),
(15, 5, 15, '2024-02-05 10:20:00', 158),
(16, 6, 16, '2024-02-06 08:35:00', 112),
(17, 7, 17, '2024-02-07 09:25:00', 138),
(18, 8, 18, '2024-02-08 10:05:00', 162),
(19, 9, 19, '2024-02-09 08:55:00', 118),
(20, 10, 20, '2024-02-10 09:45:00', 148);

INSERT INTO defects (defect_id, production_id, defect_type, defect_count) VALUES
(1, 1, 'Paint', 4),
(2, 2, 'Engine', 3),
(3, 3, 'Electrical', 6),
(4, 4, 'Paint', 2),
(5, 5, 'Brake', 5),
(6, 6, 'Engine', 4),
(7, 7, 'Electrical', 3),
(8, 8, 'Paint', 6),
(9, 9, 'Brake', 4),
(10, 10, 'Engine', 5),
(11, 11, 'Electrical', 2),
(12, 12, 'Paint', 7),
(13, 13, 'Brake', 3),
(14, 14, 'Engine', 4),
(15, 15, 'Electrical', 5),
(16, 16, 'Paint', 2),
(17, 17, 'Brake', 6),
(18, 18, 'Engine', 3),
(19, 19, 'Electrical', 4),
(20, 20, 'Paint', 5);
INSERT INTO sales (sale_id, model_id, sales_date, units_solds, revenue) VALUES
(1, 1, '2024-01-15 13:00:00', 90, 58500000),
(2, 2, '2024-01-16 14:00:00', 85, 80750000),
(3, 3, '2024-01-17 15:00:00', 70, 101500000),
(4, 4, '2024-01-18 13:30:00', 95, 52250000),
(5, 5, '2024-01-19 14:15:00', 80, 70400000),
(6, 6, '2024-01-20 15:20:00', 65, 107250000),
(7, 7, '2024-01-21 13:40:00', 60, 72000000),
(8, 8, '2024-01-22 14:35:00', 75, 82500000),
(9, 9, '2024-01-23 15:10:00', 55, 96250000),
(10, 10, '2024-01-24 13:50:00', 88, 52800000),
(11, 11, '2024-02-05 14:00:00', 78, 76440000),
(12, 12, '2024-02-06 15:00:00', 60, 111000000),
(13, 13, '2024-02-07 13:10:00', 92, 47840000),
(14, 14, '2024-02-08 14:20:00', 74, 75480000),
(15, 15, '2024-02-09 15:30:00', 68, 107440000),
(16, 16, '2024-02-10 13:40:00', 85, 49300000),
(17, 17, '2024-02-11 14:50:00', 79, 72680000),
(18, 18, '2024-02-12 15:20:00', 62, 104160000),
(19, 19, '2024-02-13 13:30:00', 58, 78300000),
(20, 20, '2024-02-14 14:40:00', 73, 78840000);


select * from models;
select count(*) from plants ;
select count(*) from defects ;
 select count(*) from production  ;
 select count(*) from sales ;
  
  
  # production capacity  per plant 
  
select plant_name , max(capacity_per_day)as production_per_day  from plants 
group by location,plant_name 
order by  production_per_day desc;

select  model_name, base_price from models  
where   base_price between 580000 and  1780000 ;

## top 5 plants  acording to the total_production  
  
select p2.plant_id ,sum(p.units_produced) as total_production  from production  as p 
join production as p2 
on p.plant_id  = p2.plant_id 
group by p2.plant_id 
order by  total_production desc 
limit 5;  


## top revenue generated car models  

select m.model_name  ,sum(s.revenue) as total_revenue from sales as s
join models as m 
on m.model_id = s.model_id
group by  m.model_name 
order by  total_revenue desc 
limit 10;

## most sold car models

select m.model_name,m.model_id , sum(s.units_solds)   total_sales  from sales as s 
join  models  as m 
on m.model_id = s.model_id 
group by m.model_name,model_id 
order by  total_sales desc ; 
    
 ## most defective car models 

select m.model_name ,sum(defect_id) as defect_count,d.defect_type from production  as p 
join  models as m   on m.model_id = p.model_id 
join defects  as  d  on d.production_id = p.production_id 
group  by m.model_name ,defect_type
order by defect_count desc ;

##  defects vs production  of difrent car models 
select m.model_name,  sum(d.defect_count) as total_defects , sum(p.units_produced)as  produced   from production  as p 
join   models as m   on p.model_id = m.model_id 
join defects as d   on d.production_id = p.production_id 
group by m.model_name 
order by total_defects desc;

#  gap between sales and production 

select  m.model_name,p.model_id , sum(p.units_produced)  as productions_of_units  , sum(s.units_solds) as sold_units ,sum(p.units_produced)-sum(s.units_solds)   as sales_gap from production as p 
join  sales as s 
on s.model_id = p.model_id   
join models  as m  on m.model_id = s.model_id    
group by p.model_id   
order by sales_gap  desc;



# segement wise revenue   

select  m.segment ,sum(s.revenue ) as total_revenue from models   as m 
join  sales  as s    on s.model_id = m.model_id  
group by  m.segment   
order by total_revenue   desc;
 
 
 ## highest revenue  of the car

SELECT model_name, total_revenue
FROM (
    SELECT m.model_name,
           SUM(s.revenue) AS total_revenue,
           DENSE_RANK() OVER (ORDER BY SUM(s.revenue) DESC) AS rnk
    FROM sales s
    JOIN models m ON s.model_id = m.model_id
    GROUP BY m.model_name
) t
WHERE rnk = 1;



