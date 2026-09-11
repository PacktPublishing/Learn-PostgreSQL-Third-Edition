--
-- Chapter 12
--

-- query available extensions

SELECT x.name, x.default_version, x.installed_version
FROM pg_available_extensions x
WHERE name IN ( 'plperl', 'pg_stat_statements' );



SELECT x.name, x.version, x.installed
FROM pg_available_extension_versions x
WHERE name IN ( 'plperl', 'pg_stat_statements' );
