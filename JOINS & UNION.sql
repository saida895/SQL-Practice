show tables;
select*from customers;
select*from delivery_partners;
select*from old_customers;
select*from old_orders;
select*from orders;
select*from restaurants;
-- =====================================================
-- PRACTICE QUESTIONS
-- =====================================================

-- SECTION A
-- 1. Show the customer name, order ID and amount of every order
--    placed by a registered customer.
  select c.customer_name,o.order_id,o.amount from customers c inner join orders o on c.customer_id=o.customer_id ;
-- 2. Show the customer name, city and amount of every order above 500.
select c.customer_name,c.city,o.amount from customers c  right join orders o on c.customer_id=o.customer_id where amount>500;
-- 3. Show the restaurant name and amount of every order.
select  r.restaurant_name,o.amount from restaurants r right join orders o on r.restaurant_id=o.restaurant_id;
-- SECTION B
-- 4. Show all customers with their order IDs and amounts, including
--    customers who have never placed an order.
select o.order_id,o.amount  from orders o left join  customers c on o.customer_id=c.customer_id;
-- 5. Show the names of customers who have never placed an order.
select c.customer_name from customers c left join orders o on c.customer_id=o.customer_id where o.customer_id is null;
-- 6. Show all restaurants with the order IDs they received, including
--    restaurants that received no order.
select r.restaurant_name,r.restaurant_id from restaurants r left join orders o on r.restaurant_id=o.restaurant_id ;
-- 7. Show the names of restaurants that have not received any order.
select r.restaurant_name from restaurants r left join orders o on r.restaurant_id=o.restaurant_id where o.restaurant_id is null;
-- SECTION C
-- 8. Show every order with the customer's name, including orders
--    placed without a customer account. Write the customers table
--    first and the orders table second.
select c.customer_name from customers c right join orders o on c.customer_id=o.customer_id;
-- 9. Show the order ID and amount of orders placed without a customer
--    account.
select o.order_id,o.amount,c.customer_id from orders o left join customers c on o.customer_id=c.customer_id where c.customer_id is null ;
-- 10. Show the result of question 6 again, but write the orders table
--     first and the restaurants table second.
select r.restaurant_name,r.restaurant_id from orders o right join restaurants r  on r.restaurant_id=o.restaurant_id where o.restaurant_id is null ;
-- SECTION D
-- 11. Show each delivery partner's name with their supervisor's name.
select d.partner_name,d.supervisor_id from delivery_partners d inner join delivery_partners se on d.supervisor_id=se.partner_id;
-- 12. Show the same list, but also include the partner who has no
--     supervisor.
select d.partner_name,d.supervisor_id from delivery_partners d left join delivery_partners se on d.supervisor_id=se.partner_id;
-- 13. Show the names of the delivery partners supervised by
--     Mohan Kumar.
select d.partner_name from delivery_partners d inner join delivery_partners s on d.supervisor_id=s.partner_id where d.supervisor_id=1;
-- SECTION E
-- 14. Show the name and city of all customers from the customers and
--     old_customers tables together, with each repeated person shown
--     only once.
select c.customer_name,c.city from customers c union select o.customer_name,o.city from old_customers o;
--
-- 15. Show the same list again, but keep every row.
select c.customer_name,c.city from customers c union all select o.customer_name,o.city from old_customers o;

-- 16. Show all orders from the orders and old_orders tables together
--     in one list, keeping every row.
select * from orders union all select* from  old_orders o;

-- SECTION F
-- 17. Show each customer's name with the number of orders they placed,
--     including customers who placed none.
 select c.customer_name,count(o.order_id) from customers c left join orders o on c.customer_id=o.customer_id group by c.customer_name,c.customer_id;
-- 18. Show each restaurant's name with the total amount of its orders,
--     only for restaurants whose total is above 2500.
select r.restaurant_name,sum(o.amount) from restaurants r inner join orders o on r.restaurant_id=o.restaurant_id group by r.restaurant_name having sum(o.amount)>2500;