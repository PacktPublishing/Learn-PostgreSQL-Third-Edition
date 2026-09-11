--
-- Chapter 12
--

-- attach a view to its extension

ALTER EXTENSION pg_stat_statements
ADD VIEW forum.pg_stat_statements;
