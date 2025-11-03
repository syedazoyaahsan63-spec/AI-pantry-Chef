-- PantryChef AI - Supabase Database Setup
-- Run this SQL in your Supabase SQL Editor

-- Create the pantry table
CREATE TABLE IF NOT EXISTS pantry (
  id BIGSERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  quantity TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc', NOW())
);

-- Enable Row Level Security (optional but recommended for production)
ALTER TABLE pantry ENABLE ROW LEVEL SECURITY;

-- Create a policy to allow all operations (for development/testing)
-- In production, you'd want more restrictive policies based on user authentication
CREATE POLICY "Allow all operations for pantry"
ON pantry
FOR ALL
USING (true)
WITH CHECK (true);

-- Optional: Create an index on name for faster searches
CREATE INDEX IF NOT EXISTS idx_pantry_name ON pantry(name);

-- Optional: Create an index on created_at for faster sorting
CREATE INDEX IF NOT EXISTS idx_pantry_created_at ON pantry(created_at DESC);

-- Additional setup for per-user rows in the main table used by the app UI
-- If your table name is "AI Chef pro", add a user_id column and RLS
ALTER TABLE "AI Chef pro" ADD COLUMN IF NOT EXISTS user_id uuid;
CREATE INDEX IF NOT EXISTS idx_ai_chef_user ON "AI Chef pro"(user_id);
ALTER TABLE "AI Chef pro" ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "ai_chef_select" ON "AI Chef pro";
DROP POLICY IF EXISTS "ai_chef_modify" ON "AI Chef pro";

CREATE POLICY "ai_chef_select" ON "AI Chef pro"
FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "ai_chef_modify" ON "AI Chef pro"
FOR ALL USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id);

-- Ensure unique constraint for upsert to work predictably
DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_constraint c
    JOIN pg_class t ON t.oid = c.conrelid
    WHERE t.relname = 'AI Chef pro' AND c.conname = 'ai_chef_user_name_key') THEN
    ALTER TABLE "AI Chef pro" ADD CONSTRAINT "ai_chef_user_name_key" UNIQUE (user_id, name);
  END IF;
END$$;


