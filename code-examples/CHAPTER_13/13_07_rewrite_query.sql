--
-- chapter 13
--
-- example of query tuning

SELECT u.username
FROM users u JOIN posts p ON p.author = u.pk
WHERE p.created_on = CURRENT_DATE - 10
AND u.pk IN ( SELECT pp.author FROM posts pp
              WHERE pp.likes = 5
	      AND pp.created_on = p.created_on );


/*

----------------------------------------------------------------------------------------------------------------------------------------------------
 Nested Loop  (cost=12765.53..17280.12 rows=99 width=15)
              (actual time=18.118..35.934 rows=100.00 loops=1)
   ->  Merge Join  (cost=12765.11..12818.38 rows=99 width=31)
                   (actual time=18.104..18.386 rows=100.00 loops=1)
         ->  Index Scan using users_pkey on users u  (cost=0.28..49.63 rows=1000 width=19)
	                                             (actual time=0.030..0.143 rows=996.00 loops=1)
         ->  Sort  (cost=12764.83..12765.07 rows=94 width=12)
	           (actual time=18.063..18.127 rows=100.00 loops=1)
               ->  HashAggregate  (cost=12760.81..12761.75 rows=94 width=12)
	                          (actual time=18.038..18.097 rows=100.00 loops=1)
                     ->  Gather  (cost=1000.00..12760.57 rows=99 width=12)
		                 (actual time=1.269..17.997 rows=100.00 loops=1)
                           Workers Planned: 2
                           Workers Launched: 2
                     ->  Gather  (cost=1000.00..12760.57 rows=99 width=12)
		                 (actual time=1.269..17.997 rows=100.00 loops=1)
                           Workers Planned: 2
                           Workers Launched: 2
                           Buffers: shared hit=7584
                           ->  Parallel Seq Scan on posts pp  (cost=0.00..11750.67 rows=41 width=12)
			                                      (actual time=8.933..14.448 rows=33.33 loops=3)
   ->  Index Scan using idx_posts_authors on posts p  (cost=0.42..45.06 rows=1 width=12)
                                                      (actual time=0.003..0.175 rows=1.00 loops=100)

 Planning:
   Buffers: shared hit=44
 Planning Time: 1.359 ms
 Execution Time: 36.028 ms
(34 rows)


*/


SELECT u.username
FROM users u JOIN posts p ON u.pk = p.author
WHERE p.likes = 5 AND p.created_on = CURRENT_DATE - 10;


/*
 Nested Loop  (cost=1000.28..12851.35 rows=99 width=15)
              (actual time=0.436..20.182 rows=100.00 loops=1)
   ->  Gather  (cost=1000.00..12760.57 rows=99 width=4)
               (actual time=0.422..19.935 rows=100.00 loops=1)
         Workers Planned: 2
         Workers Launched: 2
         ->  Parallel Seq Scan on posts p  (cost=0.00..11750.67 rows=41 width=4)
	                                   (actual time=9.457..15.218 rows=33.33 loops=3)
   ->  Memoize  (cost=0.29..0.95 rows=1 width=19)
                (actual time=0.002..0.002 rows=1.00 loops=100)
         ->  Index Scan using users_pkey on users u  (cost=0.28..0.94 rows=1 width=19)
	                                             (actual time=0.001..0.001 rows=1.00 loops=100)

 Planning:
   Buffers: shared hit=14
 Planning Time: 0.234 ms
 Execution Time: 20.225 ms
*/






/*



-----------------------------------------------------------------------------------------------------------------------------------------------
 Hash Join  (cost=38.94..403.25 rows=99 width=15)
            (actual time=0.324..0.375 rows=100.00 loops=1)
   ->  Bitmap Heap Scan on posts p  (cost=5.44..369.49 rows=99 width=4)
                                    (actual time=0.025..0.050 rows=100.00 loops=1)
         ->  Bitmap Index Scan on idx_posts_likes_created_on  (cost=0.00..5.42 rows=99 width=0)
	                                                      (actual time=0.015..0.015 rows=100.00 loops=1)
   ->  Hash  (cost=21.00..21.00 rows=1000 width=19)
             (actual time=0.294..0.294 rows=1000.00 loops=1)
         ->  Seq Scan on users u  (cost=0.00..21.00 rows=1000 width=19)
	                          (actual time=0.006..0.122 rows=1000.00 loops=1)

 Planning Time: 0.259 ms
 Execution Time: 0.405 ms
*/
