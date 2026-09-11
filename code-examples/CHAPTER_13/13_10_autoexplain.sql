--
-- chapter 13
--
-- example of queries to see autoexplain in action

\timing

SELECT count(*)
FROM posts p
JOIN users u ON u.pk = p.author
WHERE u.username NOT IN ( 'fluca1978', 'sscotty71' )
AND p.likes > 2
AND category NOT IN ( 2, 4 )
OR lower( content ) LIKE '%f%e'
AND daterange( CURRENT_DATE - 365, CURRENT_DATE ) @> p.created_on::date;
