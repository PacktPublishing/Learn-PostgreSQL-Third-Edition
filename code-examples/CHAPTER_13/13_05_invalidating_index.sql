--
-- Chapter 13
--

-- invalidating an index
-- execute by 'postgres' administator


UPDATE pg_index
SET indisvalid = false
WHERE indexrelid = 'forum.idx_post_author_created_on'::regclass;
