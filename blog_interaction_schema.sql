-- ==============================================================================
-- SAFI ACADEMY: BLOG LIKES, COMMENTS & BOOKMARKS SCHEMA
-- ساختار دیتابیس هماهنگ با جداول موجود Supabase
-- ==============================================================================

-- ۱. اطمینان از وجود ستون‌های شمارنده در جدول blogs
ALTER TABLE IF EXISTS public.blogs 
ADD COLUMN IF NOT EXISTS likes_count INT DEFAULT 0,
ADD COLUMN IF NOT EXISTS comments_count INT DEFAULT 0,
ADD COLUMN IF NOT EXISTS views_count INT DEFAULT 0;

-- ۲. جدول لایک‌های مقالات (blog_likes)
CREATE TABLE IF NOT EXISTS public.blog_likes (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    blog_id UUID NOT NULL REFERENCES public.blogs(id) ON DELETE CASCADE,
    user_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc'::text, now()),
    CONSTRAINT unique_blog_user_like UNIQUE (blog_id, user_id)
);

CREATE INDEX IF NOT EXISTS idx_blog_likes_blog ON public.blog_likes(blog_id);
CREATE INDEX IF NOT EXISTS idx_blog_likes_user ON public.blog_likes(user_id);

-- ۳. جدول نظرات مقالات (blog_comments با ستون content هماهنگ با سوپابیس)
CREATE TABLE IF NOT EXISTS public.blog_comments (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    blog_id UUID NOT NULL REFERENCES public.blogs(id) ON DELETE CASCADE,
    user_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
    content TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc'::text, now())
);

CREATE INDEX IF NOT EXISTS idx_blog_comments_blog ON public.blog_comments(blog_id);
CREATE INDEX IF NOT EXISTS idx_blog_comments_created ON public.blog_comments(blog_id, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_blog_comments_user ON public.blog_comments(user_id);

-- ۴. جدول بوکمارک‌ها (blog_bookmarks)
CREATE TABLE IF NOT EXISTS public.blog_bookmarks (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    blog_id UUID NOT NULL REFERENCES public.blogs(id) ON DELETE CASCADE,
    user_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc'::text, now()),
    CONSTRAINT unique_blog_user_bookmark UNIQUE (blog_id, user_id)
);

CREATE INDEX IF NOT EXISTS idx_blog_bookmarks_user ON public.blog_bookmarks(user_id);
CREATE INDEX IF NOT EXISTS idx_blog_bookmarks_blog ON public.blog_bookmarks(blog_id);

-- ۵. فعال‌سازی RLS و مجوزها
ALTER TABLE public.blog_likes ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.blog_comments ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.blog_bookmarks ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Blog Likes Select Policy" ON public.blog_likes;
DROP POLICY IF EXISTS "Blog Likes Insert Policy" ON public.blog_likes;
DROP POLICY IF EXISTS "Blog Likes Delete Policy" ON public.blog_likes;

DROP POLICY IF EXISTS "Blog Comments Select Policy" ON public.blog_comments;
DROP POLICY IF EXISTS "Blog Comments Insert Policy" ON public.blog_comments;
DROP POLICY IF EXISTS "Blog Comments Delete Policy" ON public.blog_comments;

DROP POLICY IF EXISTS "Blog Bookmarks Select Policy" ON public.blog_bookmarks;
DROP POLICY IF EXISTS "Blog Bookmarks Insert Policy" ON public.blog_bookmarks;
DROP POLICY IF EXISTS "Blog Bookmarks Delete Policy" ON public.blog_bookmarks;

-- پالیسی‌های دسترسی لایک
CREATE POLICY "Blog Likes Select Policy" ON public.blog_likes FOR SELECT USING (true);
CREATE POLICY "Blog Likes Insert Policy" ON public.blog_likes FOR INSERT TO authenticated WITH CHECK (auth.uid() = user_id);
CREATE POLICY "Blog Likes Delete Policy" ON public.blog_likes FOR DELETE TO authenticated USING (auth.uid() = user_id);

-- پالیسی‌های دسترسی نظرات
CREATE POLICY "Blog Comments Select Policy" ON public.blog_comments FOR SELECT USING (true);
CREATE POLICY "Blog Comments Insert Policy" ON public.blog_comments FOR INSERT TO authenticated WITH CHECK (auth.uid() = user_id);
CREATE POLICY "Blog Comments Delete Policy" ON public.blog_comments FOR DELETE TO authenticated USING (auth.uid() = user_id);

-- پالیسی‌های دسترسی بوکمارک
CREATE POLICY "Blog Bookmarks Select Policy" ON public.blog_bookmarks FOR SELECT TO authenticated USING (auth.uid() = user_id);
CREATE POLICY "Blog Bookmarks Insert Policy" ON public.blog_bookmarks FOR INSERT TO authenticated WITH CHECK (auth.uid() = user_id);
CREATE POLICY "Blog Bookmarks Delete Policy" ON public.blog_bookmarks FOR DELETE TO authenticated USING (auth.uid() = user_id);

-- اعطای دسترسی به کلاینت‌ها
GRANT ALL ON TABLE public.blog_likes TO authenticated, anon;
GRANT ALL ON TABLE public.blog_comments TO authenticated, anon;
GRANT ALL ON TABLE public.blog_bookmarks TO authenticated, anon;
