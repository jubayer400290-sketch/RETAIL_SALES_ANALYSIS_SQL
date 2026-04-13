                                                       --- MY SQL PROJECT --- 


         create database my_sql_project_1;
      
                    USE my_sql_project_1;

                        DROP TABLE retail_sales;

--- CREATE TABLE ---
 
            CREATE TABLE retail_sales
                                (
                                  transactions_id INT PRIMARY KEY,
								  sale_date DATE,
	                              sale_time TIME,
								  customer_id INT,
                                  gender VARCHAR(10),
	                              age varchar(10),
	                              category VARCHAR (15),
								  quantity INT,
	                              price_per_unit FLOAT,
	                              cogs FLOAT,
	                              total_sale FLOAT );
  
   
    
  
                                             --  DATA CHECKING   --

           SELECT * FROM retail_sales limit 6;

           select count(*) from retail_sales;

                                            -- DATA CLEANING --

SELECT * FROM retail_sales
WHERE transactions_id is null 
or  
 sale_date is null
or 
 sale_time is null
OR 
 customer_id is null
OR 
 gender is null
or 
age is null
or 
category is null
or
quantity is null
or 
price_per_unit is null
or cogs is null
or total_sale is null; 

        SET SQL_SAFE_UPDATES = 0;
     
     DELETE FROM retail_sales
     WHERE transactions_id is null 
or  
 sale_date is null
or 
 sale_time is null
OR 
 customer_id is null
OR 
 gender is null
or 
age is null
or 
category is null
or
quantity is null
or 
price_per_unit is null
or cogs is null
or total_sale is null; 



                              --- DATA EXPLORATION---
 
 --- HOW MANY SALES WE HAVE? ---
                            SELECT COUNT(transactions_id) FROM retail_sales;

--- HOW MANY UNIQUE  CUSTOMER WE HAVE??
                           SELECT COUNT(distinct customer_id) FROM retail_sales;

--- HOW MANY CATEGORY WE HAVE??
                          SELECT DISTINCT category from retail_sales;

                         -- DATA ANALYSIS AND BUSINESS KEY PROBLEM-- 


--- 1. write a SQL query to retreive all columns for sales made on '2022-11-05'
        
        
        SELECT * FROM retail_sales
               WHERE sale_date ='2022-11-05';


--- 2. write a SQL query to retreive all transactions where the 'category' is 'cloathing' and quantity sold is more than 3 in the month of nov-2022--


                   SELECT * FROM retail_sales
                      WHERE  category = 'Clothing'
                                      AND  quantity >= 3 
                                      AND sale_date between '2022-11-01' AND '2022-11-30';
 
 ---  3. write a sql query to calculate the total sales for each category--
 
                  SELECT category,
                       SUM(total_sale)  AS total_sales
                       FROM retail_sales
                         GROUP BY category;
 
 --- 4. write a sql query to find the AVG age of customers who purchase items from the 'beauty' category--
 
                       SELECT category,
                          ROUND(AVG(age), 2)
                          FROM retail_sales
                          GROUP BY category
                          HAVING category = 'Beauty';
   
   --- 5. Write a SQL query to find all transactions where the total_sale is greather than '1000'--
    
                        SELECT * FROM retail_sales 
                            WHERE total_sale > '1000' 
                            ORDER BY total_sale DESC;
    
    --- 6. write a SQL query to  find the total number of transactions (transaction_id) made by each gender in each category--
                        
                        SELECT category,
							   gender,
                               count(transactions_id) as total_trans 
						FROM retail_sales 
                        GROUP BY category,
                                 gender
                        order by 1;
   
--- 7. write  a sql query to calculate the AVG sale for each month .find out the best seeling month in each year--
 
 
                  SELECT * from 
                              (SELECT
                                      YEAR(sale_date) as year,
                                      MONTH(sale_date) as month, 
                                      AVG(total_sale) as avg_sales,
									  RANK() over(partition by year(sale_date) order by AVG(total_sale) desc) as rank_n
                  FROM retail_sales
                       group by year, month) as t1 
                                                  where rank_n = 1 ;
  
  
  --- 8.  write a sql query to find the top 5 customer based on higest total sales---
  
  
				SELECT customer_id,
                       SUM(total_sale) as total_sales
                FROM retail_sales
                GROUP BY customer_id
				ORDER BY total_sales DESC LIMIT 5;
  
  --- 9. write a sql query to find the total number of unique customer who purchase items from each category---
  
  SELECT category,
  count(DISTINCT customer_id) as unique_customer
  FROM retail_sales
  GROUP BY 1;
  
  
  --- 10. write a sql query to create each shifts and number of orders (examples morning < 12, afternoon between 12 and 17, evening > 17)----
  
      SELECT  
      case 
      when HOUR(sale_time) < 12 then 'morning'
      when HOUR(sale_time) between 12 and 17 then 'affternoon'
      else 'evening'
      END AS shifts, 
       count(*) as total_orders
       from retail_sales
       GROUP BY shifts;
      
    --- 11. Calculate the total profit & profit margin percentage for each category & rank them by profitibility.
           
                   SELECT 
                         category,
                         SUM(total_sale) as total_revenue,
                         SUM(cogs) as total_costs,
                         SUM(total_sale - cogs) AS total_profit, 
                         ROUND((SUM(total_sale - cogs)/ SUM(total_sale)) * 100, 2) as profit_margin
                         FROM retail_sales  
                         GROUP BY category
                         ORDER BY total_profit DESC;
                         
    
    
    
    --- 12. find the top 10 customer based on their total spend and the number of unique transactions they made.
    
        SELECT 
             customer_id,
             COUNT(transactions_id) AS total_transactions,
			 SUM(total_sale) as total_spend
             FROM retail_sales
             GROUP BY 1 
          ORDER BY total_spend desc limit 10;
          
                                                              ----- FINISHED -----
          
   














