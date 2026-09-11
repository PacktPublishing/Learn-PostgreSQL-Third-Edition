--
-- Chapter 11
-- section "Deadlocks"

-- session 2


BEGIN;

SELECT txid_current();

UPDATE tags SET tag = 'PL-PgSQL' WHERE tag ilike '%plpgsql%';

-- wait and continue session 1 before this

UPDATE tags SET tag = 'Python 2 and 3' WHERE tag ilike '%python%';


-- do not end the transaction
