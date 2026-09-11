--
-- Chapter 11
-- section "Multi version concurrency control"


-- session 1

BEGIN;

SELECT txid_current(), txid_current_snapshot();

UPDATE tags SET tag = upper( tag );

-- commit by hand when ready, launch the second script to see changes
