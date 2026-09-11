--
-- Chapter 11
-- section "Time within transactions"



BEGIN;
SELECT current_time;
SELECT pg_sleep_for( '10 seconds' );
SELECT current_time;
ROLLBACK;

SELECT current_time;



BEGIN;
SELECT current_time, clock_timestamp();
SELECT pg_sleep_for( '10 seconds' );
SELECT current_time, clock_timestamp();
ROLLBACK;
