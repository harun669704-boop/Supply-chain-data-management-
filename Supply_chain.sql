CREATE DATABASE supply_chain;
USE supply_chain;

/* Missing Values*/
SELECT * FROM supply_chain_data
WHERE Price IS NULL OR Number_of_products_sold IS NULL;

/* TOP Selling Products*/
SELECT Product_type , SUM(Number_of_products_sold) AS total_sales
FROM supply_chain_data
GROUP BY Product_type
ORDER BY total_sales DESC;

/* Stock shortage */
SELECT Product_type,Stock_levels,Order_quantities
FROM supply_chain_data
WHERE Stock_levels < Order_quantities

/*Supplier Performance*/
SELECT supplier_name,Round(AVG(Manufacturing_costs),2) AS Avg_cost
FROM supply_chain_data
GROUP BY Supplier_name;





