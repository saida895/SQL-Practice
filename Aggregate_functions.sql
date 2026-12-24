-- Q1.  Count the total number of products.
select count(product_id) as Total_no_of_products from products;
-- Q2.  Find the minimum and maximum product price.
select min(price) as min_price ,max(price) as max_price from products;
-- Q3.  Find the total stock and the average price of all products.
select sum(stock) as total_stock ,avg(price) as avg_price from products;
-- Q4.  Count how many products have a rating  and how many do not.
select count(*) as ratings, count(*) as nonrating from products where rating is null;
-- Q5.  Find the average rating of all products (observe how NULL is handled).
select avg(rating) as avg_rating from products;
-- Q6.  Find the total units sold across all products.
select sum(units_sold) as total_units_sold from products;
-- Q7.  Find the total discount given.
select sum(discount) as total_discount from products;
-- Q8.  Count the products in the 'Electronics' category.
select count(product_name) from products where category='Electronics';
-- Q9.  Find the average price of products in the 'Clothing' category.
select avg(price) from products where category='Clothing';
-- Q10. Find the highest rating among products of brand 'Philips' or 'Levis'.
select max(rating) from products where brand in('Philips','Levis');
-- Q11. Find the total units sold of products priced between 2000 and 10000.
select sum(units_sold) from products where price between 2000 and 10000;
-- Q12. Count the products that have no discount.
select count(*) from products where discount is null;
-- Q13. Find the total stock of products whose name contains 'Smart'.
select sum(stock) as total_stock from products where product_name like '%smart%';
-- Q14. Find the earliest and latest added date for products added after '2024-01-01'.
select min(added_date) as earliest_date ,max(added_date) from products where added_date>'2024-01-01';
-- Q15. Find the total stock of products that are NOT in the 'Stationery' or 'Accessories' category.
select sum(stock) as total_stock from products where category not in('Stationery','Accessories');
-- Q16. Find the number of distinct brands and the number of distinct categories.
select count(distinct brand) as count_of_barnd ,count(distinct category) as count_of_category from products;
-- Q17. Find the total revenue: SUM(price * units_sold).
select sum(price*units_sold) as Total_Revenue from products;
-- Q18. Find the average price of products with a rating above 4.3 and stock below 50.
select avg(price) from products where rating>4.3 and stock<50;
-- Q19. Display the name and price of the most expensive product (use ORDER BY + LIMIT 1).
select product_name,price from products order by price desc limit 1;
-- Q20. Find the total units sold for the 3 cheapest products (use a subquery with ORDER BY + LIMIT, then SUM).
select product_name from products order by price limit 3;
select sum(units_sold) from products where product_name in('Gel Pen Set','Notebook Pack','Cotton T-shirt');