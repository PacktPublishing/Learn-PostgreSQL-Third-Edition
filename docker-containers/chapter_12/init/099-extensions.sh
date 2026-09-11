#/bin/sh
set -e

psql -U postgres -c "ALTER SYSTEM SET shared_preload_libraries TO 'pg_stat_statements';" forumdb
#psql -U postgres -c "CREATE EXTENSION pg_stat_statements VERSION '1.10';" forumdb
psql -U postgres -c "CREATE EXTENSION plperl;" forumdb




psql -U postgres forumdb <<EOF
CREATE OR REPLACE FUNCTION
public.sum( a int, b int )
RETURNS int
AS \$CODE\$
   RETURN a + b;
\$CODE\$
LANGUAGE sql;
EOF
