--
-- Chapter 13
--

-- inspecting indexes from the catalogs

SELECT c.relname, c.relpages, c.reltuples,
       i.indisunique, i.indisclustered, i.indisvalid,
       pg_catalog.pg_get_indexdef( i.indexrelid, 0, true )
FROM pg_class c JOIN pg_index i
ON c.oid = i.indexrelid
WHERE i.indrelid = 'posts'::regclass;
