SELECT * FROM supply_chain_data;

--1.Total Inventory Value
SELECT 
    SUM(stock_levels * price) AS total_inventory_value
FROM supply_chain_data;

--2. On-Time Delivery Rate
SELECT 
    (SUM(CASE WHEN shipping_times <= 8 THEN 1 ELSE 0 END) * 100.0 ) / COUNT(*) 
    AS on_time_delivery_rate
FROM supply_chain_data;

--3. Average Supplier Delivery Time
SELECT AVG(lead_time) AS avg_supplier_delivery_time
FROM supply_chain_data;

--4. Total Supply Chain Costs
SELECT SUM(costs) AS total_supply_chain_costs
FROM supply_chain_data;

--5. Current Inventory Levels
SELECT SUM(stock_levels) AS total_current_inventory
FROM supply_chain_data;

--6. Reorder Points / Safety Stock
SELECT sku, product_type, stock_levels
FROM supply_chain_data
ORDER BY stock_levels ASC;

--7. Number of Orders Fulfilled
SELECT COUNT(*) AS total_orders_fulfilled
FROM supply_chain_data;

--8. Average Selling Price
SELECT 
    SUM(Revenue_Generated) / SUM(Number_of_products_sold) AS Avg_Selling_Price
FROM supply_chain_data;

--9. Average Fulfillment Time
SELECT 
    AVG(shipping_times) AS avg_fulfillment_time
FROM supply_chain_data;

--10. Supplier Performance – Top Supplier Delivery Time
SELECT 
    supplier_name,
    AVG(lead_time) AS avg_delivery_time
FROM supply_chain_data
GROUP BY supplier_name
ORDER BY avg_delivery_time ASC
LIMIT 1;

--11. Average Defect Rate
SELECT AVG(defect_rates) AS avg_defect_rate
FROM supply_chain_data;

--12. Transportation Efficiency – Average Transit Time
SELECT AVG(shipping_times) AS avg_transit_time
FROM supply_chain_data;

--13. Carrier Performance (Fastest Carrier)
SELECT 
    shipping_carriers,
    AVG(shipping_times) AS avg_transit_time
FROM supply_chain_data
GROUP BY shipping_carriers
ORDER BY avg_transit_time ASC
LIMIT 1;

--14. Cost Distribution
SELECT SUM(costs) AS total_costs
FROM supply_chain_data;

--15. Revenue Generated
SELECT SUM(revenue_generated) AS total_revenue
FROM supply_chain_data;

--16. Total Inventory Turnover
SELECT SUM(number_of_products_sold) / NULLIF(AVG(stock_levels), 0) AS inventory_turnover_units
FROM supply_chain_data;

SELECT 
    product_type,
    SUM(number_of_products_sold) / NULLIF(AVG(stock_levels), 0) AS inventory_turnover_units
FROM supply_chain_data
GROUP BY product_type;

--17. Profit Margin
SELECT 
    SUM(Revenue_Generated) AS Total_Revenue,
    SUM(Manufacturing_Costs) AS Total_Manufacturing_Costs,
    SUM(Shipping_Costs) AS Total_Shipping_Costs,
    SUM(Costs) AS Total_Other_Costs,
    (
        (SUM(Revenue_Generated) 
        - (SUM(Manufacturing_Costs) + SUM(Shipping_Costs) + SUM(Costs)))
        / SUM(Revenue_Generated)
    ) * 100 AS Overall_Profit_Margin_Percentage
FROM supply_chain_data;












