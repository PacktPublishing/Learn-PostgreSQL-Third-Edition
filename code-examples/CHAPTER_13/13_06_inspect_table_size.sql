--
-- chapter 13
-- example of query tuning
--

-- inspect tables size

SELECT relname, reltuples, pg_size_pretty( pg_relation_size( oid ) )
FROM pg_class
WHERE relname IN ( 'posts', 'users' )
AND relkind = 'r';
