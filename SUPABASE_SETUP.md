# Supabase Setup Guide for PantryChef AI

Follow these steps to connect your app to Supabase:

## Step 1: Create a Supabase Project

1. Go to [https://supabase.com](https://supabase.com)
2. Sign up or log in
3. Click **"New Project"**
4. Fill in:
   - **Project Name**: e.g., "pantry-chef"
   - **Database Password**: Choose a strong password (save it!)
   - **Region**: Choose closest to you
5. Click **"Create new project"** and wait ~2 minutes for setup

## Step 2: Get Your Supabase Credentials

1. In your Supabase dashboard, click **Settings** (gear icon) → **API**
2. Copy these two values:
   - **Project URL** (under "Project URL")
   - **anon public** key (under "Project API keys" → "anon public")

## Step 3: Configure Environment Variables

1. Open the `.env` file in this project
2. Replace the placeholders:
   ```
   VITE_SUPABASE_URL=paste_your_project_url_here
   VITE_SUPABASE_KEY=paste_your_anon_key_here
   ```

## Step 4: Create the Database Table

1. In Supabase dashboard, go to **SQL Editor** (left sidebar)
2. Click **"New query"**
3. Copy and paste the contents of `supabase-setup.sql` file
4. Click **"Run"** (or press Ctrl+Enter)
5. You should see "Success. No rows returned"

## Step 5: Verify the Table

1. Go to **Table Editor** (left sidebar)
2. You should see the `pantry` table
3. It should have 4 columns: `id`, `name`, `quantity`, `created_at`

## Step 6: Get Your Gemini API Key (Optional - if you haven't already)

1. Go to [https://makersuite.google.com/app/apikey](https://makersuite.google.com/app/apikey)
2. Sign in with your Google account
3. Click **"Create API Key"**
4. Copy the API key
5. Add it to your `.env` file:
   ```
   VITE_GEMINI_API_KEY=paste_your_gemini_key_here
   ```

## Step 7: Start Your App

1. Make sure you've saved the `.env` file with your credentials
2. Stop your dev server if it's running (Ctrl+C)
3. Restart it:
   ```bash
   npm run dev
   ```
4. The environment variables will load automatically

## Testing the Connection

1. Open your app in the browser
2. Try adding an ingredient
3. Go back to Supabase → **Table Editor** → `pantry`
4. You should see your ingredient appear in the table!

## Troubleshooting

### "Invalid API key" error
- Check that your `.env` file has the correct Supabase URL and key
- Make sure there are no extra spaces or quotes
- Restart your dev server after changing `.env`

### "relation 'pantry' does not exist" error
- Make sure you ran the SQL script in Step 4
- Check the Table Editor to verify the table exists

### Environment variables not loading
- Make sure the `.env` file is in the root directory (same level as `package.json`)
- Restart your dev server after creating/modifying `.env`
- In Vite, variables must start with `VITE_` to be exposed to the frontend

## Security Note

⚠️ **Important**: The `.env` file contains sensitive keys. Never commit it to Git!

Make sure `.env` is in your `.gitignore` file. The `.env.example` file (if present) should be committed, but not the actual `.env` with real keys.


