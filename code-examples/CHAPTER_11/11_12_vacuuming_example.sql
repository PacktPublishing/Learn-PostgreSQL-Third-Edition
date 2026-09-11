--
-- chapter 11
-- section "Vacuum"


-- get the size of the tags table
SELECT relname, relpages, reltuples, pg_size_pretty( pg_relation_size( oid ) )
FROM pg_class WHERE relname = 'tags';


INSERT INTO tags( tag )
SELECT 'FAKE-tag-#' || x
FROM generate_series( 1, 1000000 ) x;



UPDATE tags
SET tag = lower( tag )
WHERE tag like 'FAKE-%';
