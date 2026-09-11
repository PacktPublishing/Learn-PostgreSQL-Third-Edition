--
-- chapter 13
--
-- example of query tuning

/*
 Ensure there are no indexes on the table

forumdb=> DROP INDEX idx_post_author_created_on;
DROP INDEX
forumdb=> DROP INDEX idx_post_category;
DROP INDEX
forumdb=> DROP INDEX idx_post_created_on;
DROP INDEX

*/


SELECT p.title, p.created_on
FROM posts p
JOIN users u ON u.pk = p.author
WHERE u.username = 'fluca1978'
AND  daterange( CURRENT_DATE - 20, CURRENT_DATE ) @> p.created_on::date;




/*
forumdb=> EXPLAIN ANALYZE SELECT p.title, p.created_on
FROM posts p
JOIN users u ON u.pk = p.author
WHERE u.username = 'fluca1978'
AND  daterange( CURRENT_DATE - 20, CURRENT_DATE ) @> p.created_on::date;


                                                            QUERY PLAN
-------------------------------------------------------------------------------------------------------------------------------------
 Nested Loop  (cost=0.28..20123.54 rows=2 width=19)
              (actual time=1.927..126.256 rows=13.00 loops=1)
   ->  Index Scan using users_username_key on users u  (cost=0.28..8.29 rows=1 width=4)
                                                       (actual time=0.024..0.027 rows=1.00 loops=1)
   ->  Seq Scan on posts p  (cost=0.00..20084.00 rows=2500 width=23)
                            (actual time=0.076..125.097 rows=13000.00 loops=1)

 Planning:
   Buffers: shared hit=6
 Planning Time: 0.543 ms
 Execution Time: 126.305 ms


*/



/*
plan after the index on author


Nested Loop  (cost=8.45..1602.29 rows=2 width=19)
             (actual time=0.455..2.738 rows=13.00 loops=1)
   ->  Index Scan using users_username_key on users u  (cost=0.28..8.29 rows=1 width=4)
                                                       (actual time=0.038..0.041 rows=1.00 loops=1)
   ->  Bitmap Heap Scan on posts p  (cost=8.17..1593.98 rows=2 width=23)
                                    (actual time=0.412..2.684 rows=13.00 loops=1)
         ->  Bitmap Index Scan on idx_posts_authors  (cost=0.00..8.17 rows=500 width=0)
	                                             (actual time=0.179..0.179 rows=500.00 loops=1)



with a paraller execution




 -------------------------------------------------------------------------------------------------------------------------------------------------
 Gather  (cost=1008.30..13295.55 rows=13 width=19)
         (actual time=2.562..36.031 rows=12.00 loops=1)
   ->  Hash Join  (cost=8.30..12294.25 rows=5 width=19)
                  (actual time=8.991..27.753 rows=4.00 loops=3)
         ->  Parallel Seq Scan on posts p  (cost=0.00..12271.50 rows=5482 width=23)
	                                   (actual time=0.024..27.197 rows=4000.00 loops=3)
         ->  Hash  (cost=8.29..8.29 rows=1 width=4)
	           (actual time=0.027..0.027 rows=1.00 loops=3)
               ->  Index Scan using users_username_key on users u  (cost=0.28..8.29 rows=1 width=4)
	                                                           (actual time=0.021..0.023 rows=1.00 loops=3)






---------------------------------------------------------------------------------------------------------------------------------------
 Nested Loop  (cost=8.45..1601.15 rows=13 width=19) (actual time=0.415..1.660 rows=12.00 loops=1)
   ->  Index Scan using users_username_key on users u  (cost=0.28..8.29 rows=1 width=4)
                                                       (actual time=0.025..0.029 rows=1.00 loops=1)
   ->  Bitmap Heap Scan on posts p  (cost=8.18..1592.73 rows=13 width=23)
                                    (actual time=0.384..1.619 rows=12.00 loops=1)
         ->  Bitmap Index Scan on idx_posts_authors  (cost=0.00..8.17 rows=500 width=0)
	                                             (actual time=0.157..0.157 rows=500.00 loops=1)


*/
