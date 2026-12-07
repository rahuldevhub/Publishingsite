-- Apply only after the LitSpace removal is deployed and a fresh JSON backup
-- of all four tables has been verified locally.
-- No CASCADE: unexpected dependencies must stop the removal for review.
BEGIN;

SET LOCAL lock_timeout = '5s';
SET LOCAL statement_timeout = '30s';

DROP TABLE IF EXISTS public.comments;
DROP TABLE IF EXISTS public.post_likes;
DROP TABLE IF EXISTS public.litspace_posts;
DROP TABLE IF EXISTS public.litspace_categories;

COMMIT;
