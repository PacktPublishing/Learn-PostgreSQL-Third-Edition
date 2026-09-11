--
-- Chapter 14
-- Secion on auditing
--


CREATE ROLE auditor WITH NOLOGIN;

GRANT DELETE ON ALL TABLES IN SCHEMA forum TO auditor;
GRANT INSERT ON forum.posts TO auditor;
GRANT INSERT ON forum.categories TO auditor;


SET pgaudit.role TO auditor;


-- audited
INSERT INTO forum.categories( title, description )
VALUES ( 'AuditingByRole', 'Example of auditing by role' );

-- not audited
UPDATE forum.categories
SET title = lower( title );

-- not audited
SELECT count(*)
FROM forum.categories;


-- audited
DELETE FROM forum.j_posts_tags;



/*


LOG:  AUDIT: OBJECT,2,1,WRITE,DELETE,TABLE,forum.j_posts_tags,DELETE FROM forum.j_posts_tags,<not logged>
LOG:  AUDIT: OBJECT,2,1,WRITE,DELETE,TABLE,forum.j_posts_tags,DELETE FROM forum.j_posts_tags,<not logged>
*/
