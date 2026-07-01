create database blinkit;
use blinkit;
create table grocery(item_fat varchar(50)null,
item_identifier varchar(50) not null,
item_type varchar(100) null,
outlet_establishment_year INT NOT NULL,
outlet_identifier VARCHAR(50) NOT NULL,
outlet_location_type VARCHAR(50) NULL,
outlet_size VARCHAR(50) NULL,
outlet_type VARCHAR(100) NULL,
item_visibility DECIMAL(10,6) NULL,
item_weight DECIMAL(10,2) NULL,
sales_value DECIMAL(10,2) NOT NULL,
rating DECIMAL(3,1) NULL);
select * from grocery;
select * from grocery where sales_value is null;
show tables;
select count(*) from grocery;
select * from grocery limit 10;
describe grocery;
#1)Total rows are available in the table:
select count(*) from grocery;
#2)Show the first 10 records from the table:
select * from grocery limit 10;
#3)column names and datatypes in the table:
describe grocery;
#4)missing values are there in sales_value:
select count(*) from grocery where sales_value is null;
#5)missing values are there in item_weight:
select count(*) from grocery where item_weight='';
#6)missing values are there in rating:
select count(*) from grocery where rating is null;
#7)missing values are there in outlet_size
select count(*) from grocery where outlet_size is null;
#8)distinct item types are available:
select count(distinct item_type) as distinct_item from grocery;
#9)distinct outlet types are available:
select count(distinct outlet_type) as distinct_outlet from grocery;
#10)distinct outlet identifiers are available:
select count(distinct outlet_identifier) as distinct_identifier from grocery;

#Part 2: KPI Questions
#1)total sales value:
select sum(sales_value) from grocery;
#2)average sales value:
select avg(sales_value) from grocery;
#3)maximum sales value:
select max(sales_value) from grocery;
#4)minimum sales value:
select min(sales_value) from grocery;
#5)average rating:
select avg(rating) from grocery;
#6)total number of items:
select count(*) from grocery;
#7)total number of unique products:
select count(distinct item_type) as unique_products from grocery;
#8)total number of outlets:
select count(distinct outlet_identifier) as total_number_outlets from grocery;
use blinkit;
#Part 3: Product Analysis Questions
#1)item type has the highest total sales:
select item_type,sum(sales_value) as Highest_item_sales from grocery group by item_type order by Highest_item_sales desc limit 1;
#2)item type has the lowest total sales:
select item_type,sum(sales_value) as Lowest_item_sales from grocery group by item_type order by Lowest_item_sales asc limit 1;
#3)top 5 item types by total sales:
select item_type,sum(sales_value) as Top_five_items from grocery group by item_type order by sum(sales_value) desc limit 5;
#4)bottom 5 item types by total sales:
select item_type,sum(sales_value) as Least_five_items from grocery group by item_type order by sum(sales_value) asc limit 5;
#5)average sales value for each item type:
Select item_type,round(avg(sales_value),2) as average_sales_value from grocery group by item_type order by avg(sales_value) desc;
#6)total number of products under each item type:
Select item_type,count(*) AS total_number_of_products from grocery group by item_type order by total_number_of_products DESC;
#7)item type has the highest average rating:
select item_type,round(avg(rating),2) as Highest_average_rating from grocery group by item_type order by avg(rating) desc limit 1;
#8)item type has the highest average item visibility:
select item_type,round(avg(item_visibility),4) as Highest_average_item_visibility from grocery group by item_type order by avg(item_visibility) desc limit 1;

#4)Part 4: Fat Content Analysis Questions:

#1)total sales by item fat content:
select item_fat,sum(sales_value) as total_sales from grocery group by item_fat order by total_sales desc;
#2)average sales by item fat content:
select item_fat,avg(sales_value) as avg_sales from grocery group by item_fat order by avg_sales desc;
#3)Number of items are available under each fat content category:
select item_fat,count(*) as total_items from grocery group by item_fat order by total_items desc;
#4)highest average rating:
select item_fat,round(avg(rating),2) as avg_rating from grocery group by item_fat order by avg_rating desc limit 1;


#Part 5: Outlet Analysis Questions:

#1)total sales by outlet type:
select outlet_type,sum(sales_value) as total_sales from grocery group by outlet_type order by total_sales desc;
#2)highest total sales:
select outlet_type,sum(sales_value) as highest_sales from grocery group by outlet_type order by highest_sales desc limit 1;
#3)lowest total sales:
select outlet_type,sum(sales_value) as lowest_sales from grocery group by outlet_type order by lowest_sales asc limit 1;
#4)average sales by outlet type;
select outlet_type,round(avg(sales_value),2) as avg_sales from grocery group by outlet_type order by avg_sales desc;
#5)total items sold:
select outlet_type,count(*) as total_items from grocery group by outlet_type order by total_items desc;
#6)total sales by outlet size:
select outlet_size,round(sum(sales_value),2) as total_sales from grocery group by outlet_size order by total_sales desc;
#7)Highest sales by outlet size:
select outlet_size,round(sum(sales_value),2) as high_sales from grocery group by outlet_size order by high_sales desc limit 1;
#8)total sales by outlet location type:
select outlet_location_type,round(sum(sales_value),2) as total_sales from grocery group by outlet_location_type order by total_sales  desc;
#9)Highest sales by location:
select outlet_location_type,round(sum(sales_value),2) as high_sales from grocery group by outlet_location_type order by high_sales desc limit 1;
#10)average rating by outlet type:
select outlet_type,round(avg(rating),2) as avg_rating from grocery group by outlet_type order by avg_rating desc;
#6)Part 6: Year-Based Analysis Questions:
#1)total sales by outlet establishment year:
select outlet_establishment_year,round(sum(sales_value),2) as total_sales from grocery group by outlet_establishment_year order by total_sales  desc;
#2)highest sales:
select outlet_establishment_year,round(sum(sales_value),2) as high_sales from grocery group by outlet_establishment_year order by high_sales  desc limit 1;
#3)#3average sales by establishment year:
select outlet_establishment_year,round(avg(sales_value),2) as avg_sales from grocery group by outlet_establishment_year order by avg_sales  desc;
#4)outlets were established in each year:
select outlet_establishment_year,count(*) as total_outlets from grocery group by outlet_establishment_year order by total_outlets desc;
#5)average rating by establishment year:
select outlet_establishment_year,avg(rating) as avg_rating from grocery group by outlet_establishment_year order by avg_rating desc;

#7)Part 7: Business Insight Questions:

#1)outlet type and outlet size combination gives the highest sales:
select outlet_type,outlet_size,round(sum(sales_value),2) as high_sales from grocery group by outlet_type,outlet_size order by high_sales desc limit 1;
#2)location type and outlet type combination gives the highest sales:
select outlet_type,outlet_location_type,round(sum(sales_value),2) as high_sales from grocery group by outlet_type,outlet_location_type order by high_sales desc limit 1;
#3)item type performs best in each outlet type:
select item_type,outlet_type,round(sum(sales_value),2) as best_sales from grocery group by outlet_type,item_type order by best_sales desc limit 1;
#4)item types have high visibility but low sales:
select item_type,max(item_visibility),min(sales_value) as high_sales from grocery group by item_type order by high_sales desc;
#5)item types have low visibility but high sales:
select item_type,round(min(item_visibility),2),max(sales_value) as high_sales from grocery group by item_type order by high_sales desc;
use blinkit;
#8)Functions:

#1)Rank item types based on total sales:
select item_type,total_sales,dense_rank() over(order by total_sales desc) as rank_number from (select item_type,sum(sales_value) as total_sales from grocery group by item_type)as summary_table;
#2)Rank outlet types based on total sales:
select outlet_type,total_sales,dense_rank() over(order by total_sales desc) as rank_number from (select outlet_type,sum(sales_value) as total_sales from grocery group by outlet_type) as summary_table;
#3)Rank outlet sizes based on average sales:
select outlet_size,average_sales,dense_rank() over(order by average_sales desc) as rank_number from(select outlet_size,round(avg(sales_value),2) as average_sales from grocery group by outlet_size) as summary_table;
#4)Rank location tiers based on total sales:
select outlet_location_type,total_sales,dense_rank() over(order by total_sales desc) as rank_number from(select outlet_location_type,sum(sales_value) as total_sales from grocery group by outlet_location_type) as summary_table;
#5)top item type within each outlet type:
select item_type,outlet_type,total_sales,sales_rank from( select item_type,outlet_type,total_sales,rank() over(partition by outlet_type order by total_sales desc) as sales_rank from (select item_type,outlet_type,sum(sales_value) as total_sales from grocery group by item_type,outlet_type) as summary_table) as top_table where sales_rank=1;
#6)Find the top 3 item types within each outlet type:
select item_type,outlet_type,total_sales,sales_rank from (select item_type,outlet_type,total_sales,rank() over(partition by outlet_type order by total_sales desc) as sales_rank from (select item_type,outlet_type,sum(sales_value) as total_sales from grocery group by item_type,outlet_type) as summary_table) as top_table where sales_rank<=3;
#7)best outlet size within each outlet type:
select outlet_size,outlet_type,total_sales,sales_rank from(select outlet_size,outlet_type,total_sales,rank() over(partition by outlet_type order by total_sales desc) as sales_rank from (select outlet_size,outlet_type,sum(sales_value) as total_sales from grocery group by outlet_size,outlet_type)as summary_table)as best_outlet where sales_rank=1;
#8)Assign row numbers to item types based on total sales:
select item_type,total_sales,row_number() over(order by total_sales desc) as sales_rank from  (select item_type,sum(sales_value) as total_sales from grocery group by item_type) as summary_table;
#9)Create running total of sales by outlet establishment year:
select outlet_establishment_year,sales_rank,dense_rank() over(partition by outlet_establishment_year order by sales_rank desc) as running_total from (select outlet_establishment_year,sum(sales_value) as sales_rank from grocery group by outlet_establishment_year) as summary_table;
#10)Find sales contribution percentage of each item type:
select item_type,sales_rank,percent_rank() over(partition by item_type order by sales_rank desc) as sales_contribution from (select item_type,sum(sales_value) as sales_rank from grocery group by item_type) as summary_table;
#11)Find sales contribution percentage of each outlet type:
select outlet_type,sales_rank,percent_rank() over(partition by outlet_type order by sales_rank desc) as sales_contribution from (select outlet_type,sum(sales_value) as sales_rank from grocery group by outlet_type) as summary_table;
#12)Find top 2 item types by sales in each location tier:
select item_type,outlet_location_type,sales_rank,total_sales from (select item_type,outlet_location_type,total_sales,dense_rank() over(partition by item_type order by total_sales desc) as sales_rank from (select item_type,outlet_location_type,sum(sales_value) as total_sales from grocery group by item_type,outlet_location_type) as summary_table) as top_two where sales_rank<=2;
#13)Find outlet type sales rank within each outlet location type:
select outlet_type, total_sales, rank() over(partition by outlet_type order by total_sales desc) as sales_rank from (select outlet_type,sum(sales_value) as total_sales from grocery group by outlet_type) as summary_table;
#14)Find item type rank based on average rating:
select item_type, avg_rating, rank() over(order by avg_rating desc) as sales_rank from (select item_type,round(avg(rating),2) as avg_rating from grocery group by item_type) as summary_table;
#15)outlet type rank based on average rating:
select outlet_type, avg_rating, rank() over(outlet_type order by avg_rating desc) as sales_rank from (select outlet_type,round(avg(rating),2)as avg_rating from grocery group by outlet_type) as summary_table;
#16)yearly sales rank based on outlet establishment year:
select outlet_establishment_year,total_sales,rank() over(order by total_sales desc) as sales_rank from (select outlet_establishment_year,sum(sales_value) as total_sales from grocery group by outlet_establishment_year) as summary_table;
 use blinkit;
 