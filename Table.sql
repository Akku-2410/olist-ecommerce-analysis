-- 1. Customers Table
CREATE TABLE customers (
    customer_id VARCHAR(50) PRIMARY KEY,
    customer_unique_id VARCHAR(50),
    customer_zip_code_prefix INT,
    customer_city VARCHAR(50),
    customer_state VARCHAR(2)
);

-- 2. Orders Table
CREATE TABLE orders (
    order_id VARCHAR(50) PRIMARY KEY,
    customer_id VARCHAR(50) REFERENCES customers(customer_id),
    order_status VARCHAR(20),
    order_purchase_timestamp TIMESTAMP,
    order_approved_at TIMESTAMP,
    order_delivered_carrier_date TIMESTAMP,
    order_delivered_customer_date TIMESTAMP,
    order_estimated_delivery_date TIMESTAMP
);

-- 3. Order Items Table
CREATE TABLE order_items (
    order_id VARCHAR(50) REFERENCES orders(order_id),
    order_item_id INT,
    product_id VARCHAR(50),
    seller_id VARCHAR(50),
    shipping_limit_date TIMESTAMP,
    price FLOAT,
    freight_value FLOAT
);

-- 4. Order Payments Table
CREATE TABLE order_payments (
    order_id VARCHAR(50) REFERENCES orders(order_id),
    payment_sequential INT,
    payment_type VARCHAR(20),
    payment_installments INT,
    payment_value FLOAT
);

-- Feature Engineering

WITH order_view as(
SELECT 
	o.order_id,
	c.customer_unique_id,
	c.customer_city,
	c.customer_state,
	o.order_status,
	o.order_purchase_timestamp,
	o.order_delivered_customer_date,
	o.order_estimated_delivery_date,
	oi.product_id,
	oi.price,
	oi.freight_value,
	op.payment_type,
	op.payment_value,

-- Categorize Delivery Status

CASE
	WHEN o.order_delivered_customer_date IS NULL THEN 'Not Delivered'
	WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date THEN 'Late'
	ELSE 'On Time'
END AS delivery_status,

-- Calculate actual delivery time in days

EXTRACT(DAY FROM(o.order_delivered_customer_date - o.order_purchase_timestamp)) as actual_delivery_days
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN order_payments op ON o.order_id = op.order_id

)

-- Excuting CTE
SELECT * from order_view;


