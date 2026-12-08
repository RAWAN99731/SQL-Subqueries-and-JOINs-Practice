/* ============================================================
   SQL Subqueries Practice
   Database: Bike (SQL Server)
   Tables used: production.products, production.brands, production.categories
   ============================================================ */


/*Q0: Return the products (name, brand_id, price) whose price is
       higher than the average price of products in the SAME brand.
       Sort from most to least expensive.
       (Correlated subquery) */
select product_name, Brand_id, list_price
from bike.production.products As p
where list_price > (
  select  avg(list_price)
  from bike.production.products 
  where brand_id = p.brand_id
)
order by List_price DESC ;

/* Q1: Return the products whose price is LOWER than the average
       price of products in the SAME brand.
       (Correlated subquery) */
select brand_id, product_name , list_price
from Bike.Production.products p
where list_price < (
 select Avg(list_price)
 from bike.production.products
 where brand_id = p.brand_id);

/* Q2: Return the product(s) with the highest price in the table.
       (Scalar subquery with MAX) */
 select product_name,list_price
 from bike.production.products p
 where list_price = (
  select max(list_price)
  from bike.production.products
  );

/* Q2 another way: TOP 1
   Note: returns exactly one row even if there is a tie.
   Use TOP 1 WITH TIES to return all tied products. */
SELECT TOP 1 product_name, list_price
FROM bike.production.products
ORDER BY list_price DESC;

/* Q3: Return the products that belong to the brand 'Trek'.
       (Subquery with IN) */
select product_name,list_price
from bike.production.products p 
where brand_id in (
 select brand_id
 from bike.production.brands b
 where brand_name='Trek'
 );

/* Q4: Return the names of categories that have at least one
       product priced above 3000.
       (Subquery with IN) */
 select category_name
 from bike.production.categories
 where category_id in (
  select category_id
  from bike.production.products
  where list_price > 3000 
  );

/* Q5: Return the names of brands that have NO products.
       (Subquery with NOT IN)
       Note: an empty result is correct here, because every brand
       in this database has at least one product. */
select brand_name
from bike.production.brands
where brand_id Not In (
 select brand_id
 from bike.production.products
 );

/* Q6: For each category, return the most expensive product(s)
       (product name and price).
       (Correlated subquery with MAX) */
 SELECT product_name, list_price
FROM bike.production.products p
WHERE list_price = (
    SELECT MAX(list_price)
    FROM bike.production.products
    WHERE category_id = p.category_id
);

/* Challenge: Return the Trek products whose price is higher than
       the average price of the category they belong to.
       Sort from most to least expensive.
       (IN + correlated subquery combined) */
select product_name,list_price
from bike.production.products p
where brand_id in (
 select brand_id
 from bike.production.brands b
 where brand_name='Trek')

And list_price >(
 select avg(list_price)
 from bike.production.products
 where category_id = p.category_id
 )
Order by list_price DESC;


/* ============================================================
   PART 2: Same problems solved with JOIN
   ============================================================ */


/* JOIN Q1: Return the product name, price, and category name for
         products in the 'Mountain Bikes' category.
         (INNER JOIN)
         Advantage over a subquery: columns from BOTH tables
         (e.g. category_name) can be shown in the result. */

select p.product_name,p.list_price,c.category_name
from bike.production.products p
join bike.production.categories c
on p.category_id = c.category_id
where c.category_name='Mountain Bikes' ;

/* JOIN Q2 (same as Q4 above): Return the names of categories that have
         at least one product priced above 3000.
         Note: JOIN returns one row per matching product, so category names
         repeat. DISTINCT removes the duplicates. IN does not need it. */
select DISTINCT c.category_name
from bike.production.categories c
join bike.production.products p 
on c.category_id = p.category_id
where p.list_price > 3000;


/*Group By*/
select c.category_name
from bike.production.categories c
join bike.production.products p 
on c.category_id = p.category_id
where p.list_price > 3000
group by c.category_name;

/* JOIN Q3 (same as Q5 above): Return the names of brands that have NO products.
         (LEFT JOIN + IS NULL, also called an anti-join)
         The IS NULL check must be on a column from the RIGHT table (products).
         Returns empty because every brand has at least one product. */
select b.brand_name
from bike.production.brands b
left join bike.production.products p
on b.brand_id=p.brand_id
where p.product_id Is Null;

/* JOIN Q4 (same as Q6 above): For each category, return the most expensive
         product(s): category name, product name, and price.
         (JOIN + correlated subquery)
         Note: ties return all tied products. */
select c.category_name ,p.product_name,p.list_price
from bike.production.products p
join bike.production.categories c
on p.category_id=c.category_id
where p.list_price =(
 select max (list_price)
 from bike.production.products 
 where category_id = c.category_id);


 /* ============================================================
   Summary: IN vs JOIN
   - IN checks existence only, so no duplicates.
   - JOIN returns one row per match, so use DISTINCT if needed.
   - JOIN lets you display columns from both tables.
   - LEFT JOIN + IS NULL replaces NOT IN and is safe with NULLs.
   ============================================================ */