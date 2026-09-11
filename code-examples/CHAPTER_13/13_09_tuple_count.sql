--
-- chapter 13
--
-- example of querying the stats

SELECT most_common_vals, most_common_freqs
FROM pg_stats
WHERE tablename = 'posts'
AND attname = 'category';



SELECT count(*), category
FROM posts
GROUP BY category
ORDER BY category;


WITH counting AS (
     SELECT count(*) as count, category
     FROM   posts
     GROUP BY category
)
, total AS ( SELECT count(*) as count FROM posts )
, stats AS ( SELECT unnest( most_common_vals::text::text[] ) AS mcv
                       , unnest( most_common_freqs ) AS mcf
       FROM pg_stats WHERE tablename = 'posts'
       AND  attname = 'category' )
SELECT c.category, s.mcf * t.count, c.count
FROM counting c JOIN stats s ON c.category = s.mcv::int
    , total t
ORDER BY c.category;
