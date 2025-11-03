UPDATE sales SET customer_name = INITCAP(customer_name),
sales = ROUND(sales, 2),
profit = ROUND(profit, 2);