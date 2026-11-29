DROP TABLE IF EXISTS bronze.fact_payments; 

CREATE TABLE bronze.fact_payments(
	payment_id INT,
	order_id INT,
	date_key INT,
	payment_method_key INT,
	transaction_reference VARCHAR(50),
	transaction_type VARCHAR(50),
	payment_status VARCHAR(50),
	transaction_amount FLOAT, 
	gateway_fee FLOAT,
	settlement_amount FLOAT,
	settlement_date_key INT,
	failure_reason TEXT,
	refund_reference VARCHAR(50),
	refund_status VARCHAR(50)
);

DROP TABLE IF EXISTS bronze.fact_order_items;

CREATE TABLE bronze.fact_order_items(
	order_item_id INT,
	order_id INT,
	product_key INT,
	quantity INT,
	unit_price FLOAT,
	unit_cost FLOAT,
	item_discount FLOAT,
	line_total FLOAT,
	line_cost FLOAT,
	line_profit FLOAT,
	gross FLOAT
);

DROP TABLE IF EXISTS bronze.fact_orders;

CREATE TABLE bronze.fact_orders(
	order_id INT,
	customer_key INT,
	store_key INT,
	date_key INT,
	channel_key INT,
	order_time TIMESTAMP,
	order_status VARCHAR(50),
	total_items INT,
	gross_amount FLOAT,
	discount_amount FLOAT,
	tax_amount FLOAT,
	delivery_charge FLOAT,
	final_amount FLOAT,
	cancellation_reason TEXT
);

DROP TABLE IF EXISTS bronze.fact_delivery;

CREATE TABLE bronze.fact_delivery(
	delivery_id INT,
	order_id INT,
	store_key INT,
	delivery_partner_key INT,
	date_key INT,
	delivery_status VARCHAR(50),
	delivery_distance_km FLOAT,
	preparation_minutes INT,
	pickup_wait_minutes INT,
	estimated_delivery_minutes INT,
	actual_delivery_minutes INT,
	promised_delivery_time TIMESTAMP,
	actual_delivery_time TIMESTAMP,
	delay_minutes INT,
	delivery_fee FLOAT,
	delivery_cost FLOAT,
	delivery_rating INT,
	cancellation_reason TEXT
);

DROP TABLE IF EXISTS bronze.dim_delivery_partner;

CREATE TABLE bronze.dim_delivery_partner(
	delivery_partner_key INT,
	partner_id VARCHAR(50),
	partner_name VARCHAR(50),
	partner_type VARCHAR(50),
	service_area VARCHAR(50),
	contract_type VARCHAR(50),
	partner_status VARCHAR(50)
);

DROP TABLE IF EXISTS bronze.dim_order_channel;

CREATE TABLE bronze.dim_order_channel(
	channel_key INT,
	channel_name VARCHAR(50),
	channel_category VARCHAR(50),
	platform_name VARCHAR(50)
);

DROP TABLE IF EXISTS bronze.dim_payment_method;

CREATE TABLE bronze.dim_payment_method(
	payment_method_key INT,
	payment_method VARCHAR(50),
	payment_provider VARCHAR(50),
	payment_category VARCHAR(50)
);

DROP TABLE IF EXISTS bronze.dim_product;

CREATE TABLE bronze.dim_product(
	product_key INT,
	product_id VARCHAR(50),
	product_name VARCHAR(50),
	category VARCHAR(50),
	food_type VARCHAR(50),
	spice_level VARCHAR(50),
	availability_status VARCHAR(50)
);

DROP TABLE IF EXISTS bronze.dim_store;

CREATE TABLE bronze.dim_store(
	store_key INT,
	store_id VARCHAR(50),
	store_name VARCHAR(50),
	store_type VARCHAR(50),
	city VARCHAR(50),
	state VARCHAR(50),
	opening_date DATE,
	monthly_rent INT
);

DROP TABLE IF EXISTS bronze.dim_customer;

CREATE TABLE bronze.dim_customer(
	customer_key INT,
	customer_id VARCHAR(50),
	customer_name VARCHAR(50),
	gender VARCHAR(50),
	age_group VARCHAR(50),
	city VARCHAR(50),
	state VARCHAR(50),
	registration_date DATE,
	customer_segment VARCHAR(50)
);

DROP TABLE IF EXISTS bronze.dim_date;

CREATE TABLE bronze.dim_date(
	date_key INT,
	full_date DATE,
	day INT,
	day_name VARCHAR(50),
	week_number INT,
	month_number INT,
	month_name VARCHAR(50),
	quarter VARCHAR(5),
	year INT,
	month_year VARCHAR(50),
	year_month_sort INT,
	is_weekend VARCHAR(10),
	is_weekday VARCHAR(10)
);
