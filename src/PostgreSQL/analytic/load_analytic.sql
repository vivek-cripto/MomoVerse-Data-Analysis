CREATE OR REPLACE PROCEDURE analytic.load_analytic()
LANGUAGE plpgsql
AS $$
	DECLARE
		start_time TIMESTAMP;
		end_time TIMESTAMP;
		batch_start_time TIMESTAMP;
		batch_end_time TIMESTAMP;

	BEGIN

		batch_start_time := clock_timestamp();

		RAISE NOTICE '===========================================';
		RAISE NOTICE 'Loading Analytic Layer';
		RAISE NOTICE '===========================================';

		RAISE NOTICE '----------------------------------------------------------';

		RAISE NOTICE 'TRUNCATE TABLE dim_customer';
		start_time := clock_timestamp();
		
		TRUNCATE TABLE analytic.dim_customer;
		RAISE NOTICE 'INSERT INTO TABLE dim_customer';

		INSERT INTO analytic.dim_customer(
			customer_key,
			customer_id,
			customer_name,
			gender,
			age_group,
			city,
			state,
			registration_date,
			customer_segment 
		)
		SELECT customer_key,
			customer_id,
			TRIM(customer_name) AS customer_name,
			TRIM(gender) AS gender,
			age_group,
			TRIM(city) city,
			TRIM(state) state,
			registration_date,
			TRIM(customer_segment) AS customer_segment
		FROM(
		SELECT *, ROW_NUMBER() OVER(PARTITION BY customer_id ORDER BY registration_date DESC) AS flag 
		FROM raw.dim_customer 
		WHERE customer_id IS NOT NULL)t 
		WHERE flag = 1;
		
		end_time := clock_timestamp();
		RAISE NOTICE 'Load Duration: % seconds', EXTRACT(EPOCH FROM (end_time - start_time));

		RAISE NOTICE '----------------------------------------------------------';

		
		RAISE NOTICE 'TRUNCATE TABLE dim_date';
		start_time := clock_timestamp();
		
		TRUNCATE TABLE analytic.dim_date;
		RAISE NOTICE 'INSERT INTO TABLE dim_date';
		INSERT INTO analytic.dim_date(
			date_key,
			full_date,
			day,
			day_name,
			week_number,
			month_number,
			month_name,
			quarter,
			year,
			month_year,
			year_month_sort,
			is_weekend,
			is_weekday
		)
		SELECT date_key,
			full_date,
			day,
			TRIM(day_name) day_name,
			week_number,
			month_number,
			TRIM(month_name) AS month_name,
			TRIM(quarter) AS quarter,
			year,
			TRIM(month_year) AS month_year,
			year_month_sort,
			TRIM(is_weekend) is_weekend,
			TRIM(is_weekday) is_weekday
		FROM
		(SELECT *, ROW_NUMBER() OVER (PARTITION BY date_key ORDER BY full_date) AS flag 
		FROM raw.dim_date 
		WHERE date_key IS NOT NULL)t
		WHERE flag = 1;

		end_time := clock_timestamp();
		RAISE NOTICE 'Load Duration: % seconds', EXTRACT(EPOCH FROM (end_time - start_time));

		RAISE NOTICE '----------------------------------------------------------';

		RAISE NOTICE 'TRUNCATE TABLE dim_delivery_partner';
		start_time := clock_timestamp();
		
		TRUNCATE TABLE analytic.dim_delivery_partner;
		RAISE NOTICE 'INSERT INTO TABLE dim_delivery_partner';
		INSERT INTO analytic.dim_delivery_partner(
			delivery_partner_key,
			partner_id,
			partner_name,
			partner_type,
			service_area,
			contract_type,
			partner_status
		)
		SELECT delivery_partner_key,
			partner_id,
			TRIM(partner_name) AS partner_name,
			TRIM(partner_type) AS partner_type,
			TRIM(service_area) AS service_area,
			TRIM(contract_type) AS contract_type,
			TRIM(partner_status) AS partner_status
		FROM
		(SELECT *,ROW_NUMBER() OVER (PARTITION BY partner_id ORDER BY delivery_partner_key) AS flag 
		FROM raw.dim_delivery_partner 
		WHERE partner_id IS NOT NULL)t 
		WHERE flag = 1;

		end_time := clock_timestamp();
		RAISE NOTICE 'LOAD DURATION: % seconds', EXTRACT(EPOCH FROM (end_time-start_time));

		RAISE NOTICE '----------------------------------------------------------';

		RAISE NOTICE 'TRUNCATE TABLE dim_order_channel';
		start_time := clock_timestamp();
		
		TRUNCATE TABLE analytic.dim_order_channel;
		RAISE NOTICE 'INSERT INTO TABLE dim_order_channel';

		INSERT INTO analytic.dim_order_channel(
			channel_key,
			channel_name,
			channel_category,
			platform_name
		)
		SELECT channel_key,
			TRIM(channel_name) channel_name,
			TRIM(channel_category) channel_category,
			TRIM(platform_name) platform_name
		FROM raw.dim_order_channel;

		end_time := clock_timestamp();
		RAISE NOTICE 'LOAD DURATION: % seconds', EXTRACT(EPOCH FROM (end_time-start_time));

		RAISE NOTICE '----------------------------------------------------------';

		RAISE NOTICE 'TRUNCATE TABLE dim_payment_method';
		start_time := clock_timestamp();
		
		TRUNCATE TABLE analytic.dim_payment_method;
		RAISE NOTICE 'INSERT INTO TABLE dim_payment_method';

		INSERT INTO analytic.dim_payment_method(
			payment_method_key,
			payment_method,
			payment_provider,
			payment_category
		)
		SELECT payment_method_key,
			TRIM(payment_method) payment_method,
			TRIM(payment_provider) payment_provider,
			TRIM(payment_category) payment_category
		FROM raw.dim_payment_method;

		end_time := clock_timestamp();
		RAISE NOTICE 'Load Duration: % seconds', EXTRACT(EPOCH FROM (end_time - start_time));

		RAISE NOTICE '----------------------------------------------------------';

		RAISE NOTICE 'TRUNCATE TABLE dim_product';
		start_time := clock_timestamp();
		
		TRUNCATE TABLE analytic.dim_product;
		RAISE NOTICE 'INSERT INTO TABLE dim_product';
		INSERT INTO analytic.dim_product(
			product_key,
			product_id,
			product_name,
			category,
			food_type,
			spice_level,
			availability_status
		)
		SELECT product_key,
			product_id,
			TRIM(product_name) product_name,
			TRIM(category) category,
			TRIM(food_type) food_type,
			TRIM(spice_level) spice_level,
			TRIM(availability_status) availability_status
		FROM
		(SELECT *, ROW_NUMBER() OVER (PARTITION BY product_id ORDER BY product_id) AS flag 
		FROM raw.dim_product 
		WHERE product_id IS NOT NULL)t
		WHERE flag = 1;

		end_time := clock_timestamp();
		RAISE NOTICE 'Load Duration: % seconds', EXTRACT(EPOCH FROM (end_time - start_time));

		RAISE NOTICE '----------------------------------------------------------';

		RAISE NOTICE 'TRUNCATE TABLE dim_store';
		start_time := clock_timestamp();
		
		TRUNCATE TABLE analytic.dim_store;
		RAISE NOTICE 'INSERT INTO TABLE dim_store';
		INSERT INTO analytic.dim_store(
			store_key,
			store_id,
			store_name,
			store_type,
			city,
			state,
			opening_date,
			monthly_rent
		)
		SELECT store_key,
			TRIM(store_id) store_id,
			TRIM(store_name) store_name,
			TRIM(store_type) store_type,
			TRIM(city) city,
			TRIM(state) state,
			opening_date,
			monthly_rent
		FROM
		(SELECT *, ROW_NUMBER() OVER (PARTITION BY store_id ORDER BY opening_date) AS flag FROM raw.dim_store
		WHERE store_id IS NOT NULL)t
		WHERE flag = 1;

		end_time := clock_timestamp();
		RAISE NOTICE 'Load Duration: % seconds', EXTRACT(EPOCH FROM (end_time - start_time));

		RAISE NOTICE '----------------------------------------------------------';

		RAISE NOTICE 'TRUNCATE TABLE fact_delivery';
		start_time := clock_timestamp();
		
		TRUNCATE TABLE analytic.fact_delivery;
		RAISE NOTICE 'INSERT INTO TABLE fact_delivery';
		INSERT INTO analytic.fact_delivery(
			delivery_id,
			order_id,
			store_key,
			delivery_partner_key,
			date_key,
			delivery_status,
			delivery_distance_km,
			preparation_minutes,
			pickup_wait_minutes,
			estimated_delivery_minutes,
			actual_delivery_minutes,
			promised_delivery_time,
			actual_delivery_time,
			delay_minutes,
			delivery_fee,
			delivery_cost,
			delivery_rating,
			cancellation_reason
		)
		SELECT delivery_id,
			order_id,
			store_key,
			delivery_partner_key,
			date_key,
			TRIM(delivery_status) delivery_status,
			delivery_distance_km,
			preparation_minutes,
			pickup_wait_minutes,
			estimated_delivery_minutes,
			actual_delivery_minutes,
			promised_delivery_time,
			actual_delivery_time,
			delay_minutes,
			delivery_fee,
			delivery_cost,
			delivery_rating,
			TRIM(cancellation_reason) cancellation_reason
		FROM raw.fact_delivery;

		end_time := clock_timestamp();
		RAISE NOTICE 'Load Duration: % seconds', EXTRACT(EPOCH FROM (end_time - start_time));

		RAISE NOTICE '----------------------------------------------------------';

		RAISE NOTICE 'TRUNCATE TABLE fact_order_items';
		start_time := clock_timestamp();
		
		TRUNCATE TABLE analytic.fact_order_items;
		RAISE NOTICE 'INSERT INTO TABLE fact_order_items';

		INSERT INTO analytic.fact_order_items(
			order_item_id,
			order_id,
			product_key,
			quantity,
			unit_price,
			unit_cost,
			item_discount,
			line_total,
			line_cost,
			line_profit,
			gross
		)
		SELECT * FROM raw.fact_order_items;

		end_time := clock_timestamp();
		RAISE NOTICE 'Load Duration: % seconds', EXTRACT(EPOCH FROM (end_time - start_time));

		RAISE NOTICE '----------------------------------------------------------';		

		RAISE NOTICE 'TRUNCATE TABLE fact_orders';
		start_time := clock_timestamp();
		
		TRUNCATE TABLE analytic.fact_orders;
		RAISE NOTICE 'INSERT INTO TABLE fact_orders';	
		INSERT INTO analytic.fact_orders(
			order_id,
			customer_key,
			store_key,
			date_key,
			channel_key,
			order_time,
			order_status,
			total_items,
			gross_amount,
			discount_amount,
			tax_amount,
			delivery_charge,
			final_amount,
			cancellation_reason
		)
		SELECT order_id,
			customer_key,
			store_key,
			date_key,
			channel_key,
			order_time,
			TRIM(order_status) order_status,
			total_items,
			gross_amount,
			discount_amount,
			tax_amount,
			delivery_charge,
			final_amount,
			TRIM(cancellation_reason) cancellation_reason
		FROM raw.fact_orders;
		end_time := clock_timestamp();
		RAISE NOTICE 'Load Duration: % seconds', EXTRACT(EPOCH FROM (end_time - start_time));

		RAISE NOTICE '----------------------------------------------------------';

		RAISE NOTICE 'TRUNCATE TABLE fact_payments';
		start_time := clock_timestamp();
		
		TRUNCATE TABLE analytic.fact_payments;
		RAISE NOTICE 'INSERT INTO TABLE fact_payments';
		INSERT INTO analytic.fact_payments(
			payment_id,
			order_id,
			date_key,
			payment_method_key,
			transaction_reference,
			transaction_type,
			payment_status,
			transaction_amount,
			gateway_fee,
			settlement_amount,
			settlement_date_key,
			failure_reason,
			refund_reference,
			refund_status
		)
		SELECT payment_id,
			order_id,
			date_key,
			payment_method_key,
			TRIM(transaction_reference) transaction_reference,
			TRIM(transaction_type) transaction_type,
			TRIM(payment_status) payment_status,
			transaction_amount,
			gateway_fee,
			settlement_amount,
			settlement_date_key,
			TRIM(failure_reason) failure_reason,
			TRIM(refund_reference) refund_reference,
			TRIM(refund_status) refund_status
		FROM raw.fact_payments;

		end_time := clock_timestamp();
		RAISE NOTICE 'Load Duration: % seconds', EXTRACT(EPOCH FROM (end_time - start_time));

		RAISE NOTICE '----------------------------------------------------------';

		batch_end_time := clock_timestamp();
		RAISE NOTICE 'Load Duration: % seconds', EXTRACT(EPOCH FROM (batch_end_time - batch_start_time));

	END;
$$
		
		
