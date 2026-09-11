--
-- Chapter 11
-- section "Virtual and real transaction identifiers"



BEGIN;
SELECT txid_current_if_assigned();

SELECT count(*) FROM tags;

SELECT txid_current_if_assigned();

UPDATE tags SET tag = upper( tag );

SELECT txid_current_if_assigned(), txid_current();

ROLBACK;
