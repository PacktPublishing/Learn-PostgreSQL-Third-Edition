--
-- Creates a policy for the users table
--

ALTER TABLE posts ENABLE ROW LEVEL SECURITY;

CREATE POLICY manage_only_my_posts
          ON posts
          FOR ALL
          USING ( author = ( SELECT pk FROM users
                             WHERE username = CURRENT_ROLE ) )
         WITH CHECK ( author = ( SELECT pk FROM users
                             WHERE username = CURRENT_ROLE )
                     AND
                     last_edited_on + '1 day'::interval >= CURRENT_TIMESTAMP );
