--After successfully creating a procedure then RUN command: CALL bronze.load_bronze();

CREATE OR REPLACE PROCEDURE bronze.load_bronze()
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
		RAISE NOTICE 'Loading Bronze Layer';
		RAISE NOTICE '===========================================';

		RAISE NOTICE '----------------------------------------------------------';

		RAISE NOTICE 'TRUNCATE TABLE dim_customer';
		start_time := clock_timestamp();
		
		TRUNCATE TABLE bronze.dim_customer;
		RAISE NOTICE 'INSERT INTO TABLE dim_customer';
		COPY bronze.dim_customer 
		FROM 'C:\Users\vivek\Downloads\momoverse\Datasets\dim_customer.csv' 
		WITH (FORMAT csv, HEADER true, DELIMITER ',');
		end_time := clock_timestamp();
		RAISE NOTICE 'Load Duration: % seconds', EXTRACT(EPOCH FROM (end_time - start_time));

		RAISE NOTICE '----------------------------------------------------------';
		
		RAISE NOTICE 'TRUNCATE TABLE dim_date';
		start_time := clock_timestamp();
		
		TRUNCATE TABLE bronze.dim_date;
		RAISE NOTICE 'INSERT INTO TABLE dim_date';
		COPY bronze.dim_date 
		FROM 'C:\Users\vivek\Downloads\momoverse\Datasets\dim_date.csv' 
		WITH (FORMAT csv, HEADER true, DELIMITER ',');
		end_time := clock_timestamp();
		RAISE NOTICE 'Load Duration: % seconds', EXTRACT(EPOCH FROM (end_time - start_time));

		RAISE NOTICE '----------------------------------------------------------';

		RAISE NOTICE 'TRUNCATE TABLE dim_delivery_partner';
		start_time := clock_timestamp();
		
		TRUNCATE TABLE bronze.dim_delivery_partner;
		RAISE NOTICE 'INSERT INTO TABLE dim_delivery_partner';
		COPY bronze.dim_delivery_partner
		FROM 'C:\Users\vivek\Downloads\momoverse\Datasets\dim_delivery_partner.csv' 
		WITH (FORMAT csv, HEADER true, DELIMITER ',');
		end_time := clock_timestamp();
		RAISE NOTICE 'Load Duration: % seconds', EXTRACT(EPOCH FROM (end_time - start_time));

		RAISE NOTICE '----------------------------------------------------------';

		RAISE NOTICE 'TRUNCATE TABLE dim_order_channel';
		start_time := clock_timestamp();
		
		TRUNCATE TABLE bronze.dim_order_channel;
		RAISE NOTICE 'INSERT INTO TABLE dim_order_channel';
		COPY bronze.dim_order_channel 
		FROM 'C:\Users\vivek\Downloads\momoverse\Datasets\dim_order_channel.csv' 
		WITH (FORMAT csv, HEADER true, DELIMITER ',');
		end_time := clock_timestamp();
		RAISE NOTICE 'Load Duration: % seconds', EXTRACT(EPOCH FROM (end_time - start_time));

		RAISE NOTICE '----------------------------------------------------------';

		RAISE NOTICE 'TRUNCATE TABLE dim_payment_method';
		start_time := clock_timestamp();
		
		TRUNCATE TABLE bronze.dim_payment_method;
		RAISE NOTICE 'INSERT INTO TABLE dim_payment_method';
		COPY bronze.dim_payment_method 
		FROM 'C:\Users\vivek\Downloads\momoverse\Datasets\dim_payment_method.csv' 
		WITH (FORMAT csv, HEADER true, DELIMITER ',');
		end_time := clock_timestamp();
		RAISE NOTICE 'Load Duration: % seconds', EXTRACT(EPOCH FROM (end_time - start_time));

		RAISE NOTICE '----------------------------------------------------------';

		RAISE NOTICE 'TRUNCATE TABLE dim_product';
		start_time := clock_timestamp();
		
		TRUNCATE TABLE bronze.dim_product;
		RAISE NOTICE 'INSERT INTO TABLE dim_product';
		COPY bronze.dim_product 
		FROM 'C:\Users\vivek\Downloads\momoverse\Datasets\dim_product.csv' 
		WITH (FORMAT csv, HEADER true, DELIMITER ',');
		end_time := clock_timestamp();
		RAISE NOTICE 'Load Duration: % seconds', EXTRACT(EPOCH FROM (end_time - start_time));

		RAISE NOTICE '----------------------------------------------------------';

		RAISE NOTICE 'TRUNCATE TABLE dim_store';
		start_time := clock_timestamp();
		
		TRUNCATE TABLE bronze.dim_store;
		RAISE NOTICE 'INSERT INTO TABLE dim_store';
		COPY bronze.dim_store 
		FROM 'C:\Users\vivek\Downloads\momoverse\Datasets\dim_store.csv' 
		WITH (FORMAT csv, HEADER true, DELIMITER ',');
		end_time := clock_timestamp();
		RAISE NOTICE 'Load Duration: % seconds', EXTRACT(EPOCH FROM (end_time - start_time));

		RAISE NOTICE '----------------------------------------------------------';

		RAISE NOTICE 'TRUNCATE TABLE fact_delivery';
		start_time := clock_timestamp();
		
		TRUNCATE TABLE bronze.fact_delivery;
		RAISE NOTICE 'INSERT INTO TABLE fact_delivery';
		COPY bronze.fact_delivery 
		FROM 'C:\Users\vivek\Downloads\momoverse\Datasets\fact_delivery.csv' 
		WITH (FORMAT csv, HEADER true, DELIMITER ',');
		end_time := clock_timestamp();
		RAISE NOTICE 'Load Duration: % seconds', EXTRACT(EPOCH FROM (end_time - start_time));

		RAISE NOTICE '----------------------------------------------------------';

		RAISE NOTICE 'TRUNCATE TABLE fact_order_items';
		start_time := clock_timestamp();
		
		TRUNCATE TABLE bronze.fact_order_items;
		RAISE NOTICE 'INSERT INTO TABLE fact_order_items';
		COPY bronze.fact_order_items 
		FROM 'C:\Users\vivek\Downloads\momoverse\Datasets\fact_order_items.csv' 
		WITH (FORMAT csv, HEADER true, DELIMITER ',');
		end_time := clock_timestamp();
		RAISE NOTICE 'Load Duration: % seconds', EXTRACT(EPOCH FROM (end_time - start_time));

		RAISE NOTICE '----------------------------------------------------------';		

		RAISE NOTICE 'TRUNCATE TABLE fact_orders';
		start_time := clock_timestamp();
		
		TRUNCATE TABLE bronze.fact_orders;
		RAISE NOTICE 'INSERT INTO TABLE fact_orders';
		COPY bronze.fact_orders 
		FROM 'C:\Users\vivek\Downloads\momoverse\Datasets\fact_orders.csv' 
		WITH (FORMAT csv, HEADER true, DELIMITER ',');
		end_time := clock_timestamp();
		RAISE NOTICE 'Load Duration: % seconds', EXTRACT(EPOCH FROM (end_time - start_time));

		RAISE NOTICE '----------------------------------------------------------';

		RAISE NOTICE 'TRUNCATE TABLE fact_payments';
		start_time := clock_timestamp();
		
		TRUNCATE TABLE bronze.fact_payments;
		RAISE NOTICE 'INSERT INTO TABLE fact_payments';
		COPY bronze.fact_payments 
		FROM 'C:\Users\vivek\Downloads\momoverse\Datasets\fact_payments.csv' 
		WITH (FORMAT csv, HEADER true, DELIMITER ',');
		end_time := clock_timestamp();
		RAISE NOTICE 'Load Duration: % seconds', EXTRACT(EPOCH FROM (end_time - start_time));

		RAISE NOTICE '----------------------------------------------------------';	
	END;
$$


	
