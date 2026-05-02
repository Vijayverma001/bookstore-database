create database vj_book_store;
use vj_book_store;

drop table  if exists books;
create table books(
Book_id int primary key,
Title varchar(100),
Author varchar(100),
Genre varchar(50),
Published_year int,
Price numeric(10,2),
Stock int
) ;



drop table  if exists customers;
create table customers(
Customer_id int primary key ,
Name varchar(100),
Email varchar(100),
Phone varchar(50),
City varchar(100),
Country varchar(100)

);



drop table if exists orders;

create table orders(
Order_id int primary key,
Customer_id int references customers(Customer_id),
Book_id int references books(Book_id),
Order_date date,
Quntity int,
Total_amount numeric(10,2)
);



-- 11 BASIC QUESTION in SQL

-- 1 retrieve all books in the fiction genre
select * from books where Genre="Fiction";


-- 2 find books published after the year 1950
select * from books where Published_year > "1950" ;


-- 3 list all customer from canada
select * from customers where Country="canada";

-- 4 show orders placed in november 2023
  select * from orders where Order_date  between "2023-11-01" and "2023-11-30" ;
  

-- 5 retrieve all the stock of books available 
select sum(Stock) as total_stk  from books;

-- 6 find the most expensive book 
select * from books order by Price desc limit 1 ;

-- 7 show all customer who ordered more than 1 quantity of a book
select * from orders where Quntity > 1;

-- 8 retrieve all orders where the total amount exceeds $20
select * from orders where Total_amount > 20;


 -- 9 list all genre that's available in books table
 select distinct Genre from books;
 
 
 -- 10 find the book with lowest stock 
 select * from books order by Stock asc limit 1 ;
 
-- 11 calculate the total revenue genrated from all orders
select sum(Total_amount)as revenue from orders;

-- 9 advance question in SQL

-- 1 retrieve the total number of books sold for each genre
select Genre,sum(Quntity)as sum_qunty from books join orders
on books.Book_id= orders.Book_id group by Genre ;

-- 2 find the avg price of books in the "fantasy" genre
select genre, avg(price) from books where genre="Fantasy";

-- 3 list customers who have placed at least 2 orders
select  orders.customer_id, customers.Name ,  count(Order_id)as order_count 
from orders 
join customers on orders.Customer_id = customers.Customer_id
group by orders.customer_id, Name 
having count(Order_id) >=2 ;
 

-- 4 find  the most frequntly ordered book
select  Book_id ,count(Order_id) from orders group by Book_id order by count(order_id) desc limit 1 ;


-- 5 show the top three expensive books of 'fantasy' genre
select  genre,price from books where Genre = 'Fantasy' order by price desc limit 3;

-- 6 retrieve the total quantity  of books sold by each author  

select author, sum(Quntity) 
from books join orders on books.Book_id = orders.Book_id
group by books.author ;

-- 7 list the cities where customer spent over $30 are located
select distinct city,Total_amount 
from customers join orders on customers.Customer_id = orders.Customer_id
 where orders.Total_amount >=30;

-- 8 find the customer who spend the most on orders
 select customers.customer_id , customers.name, sum(Total_amount) as spent
 from customers join orders 
 on customers.Customer_id = orders.Customer_id
 group by  customers.name , customers.customer_id 
 order by spent desc limit 1;
 
--  9 calculate the stock remaining after fulfil all order
select books.Book_id, books.title ,books.stock, coalesce(sum(orders.Quntity) ,0)as order_quantity,
books.stock - coalesce(sum(orders.Quntity) ,0) as remaining_stock
from books left join orders on books.Book_id = orders.Book_id 
group by books.Book_id ;

 
 
 

select * from books;
select * from customers;
select * from orders;
