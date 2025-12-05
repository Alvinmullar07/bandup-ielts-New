# ⚡ Supabase Setup Guide

To connect your app to the cloud database, follow these steps:

## 1. Create a Supabase Project
1. Go to [database.new](https://database.new) and sign in with GitHub.
2. Click "New Project".
3. Name it **"IELTS Prep Platform"**.
4. Set a strong database password (save this!).
5. Choose a region close to you (e.g., London, Frankfurt, New York).
6. Click **"Create new project"**.

## 2. Get Your API Keys
Once the project is created (takes ~1 minute):
1. Go to **Project Settings** (cog icon at the bottom left).
2. Click on **API**.
3. You will see `Project URL` and `anon` / `public` key.

## 3. Connect Your App
Create a file named `.env.local` in your project root folder (`c:\Users\SAHCO\.gemini\antigravity\ruby-cassini-ielts`) and paste the following, replacing the values with your actual keys:

```bash
NEXT_PUBLIC_SUPABASE_URL=https://your-project-id.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

## 4. Restart Server
After creating the file, restart your development server:
1. Press `Ctrl + C` in the terminal to stop the server.
2. Run `npm run dev` again.

---

## 🚀 Next Steps (After Connection)
Once you have added the keys, we can:
1. Create the `users` table.
2. Build the **Login Page**.
3. Save your first real test score!
