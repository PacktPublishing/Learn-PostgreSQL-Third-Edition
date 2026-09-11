--
-- Chapter 11
-- section "Serializable"


-- session 1

BEGIN TRANSACTION ISOLATION LEVEL SERIALIZABLE;

SELECT txid_current();

UPDATE tags SET tag = '{' || tag || '}';

-- commit by hand when ready, launch the second script to see changes
