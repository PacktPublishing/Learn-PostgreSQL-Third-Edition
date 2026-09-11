--
-- Chapter 11
-- section "Deadlocks"

-- session 1


BEGIN;

SELECT txid_current();

UPDATE tags SET tag = 'Python 3' WHERE tag ilike '%python%';

-- wait and execute the second session before continuing


UPDATE tags SET tag = 'PL/PgSQL' WHERE tag ilike '%plpgsql%';

-- do not end the transaction
