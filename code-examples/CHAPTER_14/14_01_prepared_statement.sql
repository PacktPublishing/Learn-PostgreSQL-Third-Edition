--
-- Chapter 14
-- Secion on auditng
--

PREPARE my_query( text ) AS
SELECT *
FROM forum.categories
WHERE title like $1;



EXECUTE my_query( 'Database' );
