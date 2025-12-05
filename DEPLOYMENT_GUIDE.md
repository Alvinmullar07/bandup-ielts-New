# 🚀 Deployment Guide: IELTS Prep Platform

This guide will walk you through deploying your IELTS Prep Platform to **Vercel**, the recommended hosting platform for Next.js applications.

## 📋 Prerequisites

1.  **GitHub Account**: To host your code repository.
2.  **Vercel Account**: Sign up at [vercel.com](https://vercel.com) (you can log in with GitHub).
3.  **Supabase Project**: You already have this set up.

---

## 1️⃣ Push Code to GitHub

Since you are running this locally, you need to push your code to a GitHub repository.

1.  **Initialize Git** (if not already done):
    ```bash
    git init
    git add .
    git commit -m "Initial commit - IELTS Prep Platform Ready"
    ```

2.  **Create a Repository on GitHub**:
    *   Go to [github.com/new](https://github.com/new).
    *   Name it `ielts-prep-platform`.
    *   Click **Create repository**.

3.  **Push your code**:
    *   Copy the commands shown on GitHub under "…or push an existing repository from the command line".
    *   They will look like this:
        ```bash
        git remote add origin https://github.com/YOUR_USERNAME/ielts-prep-platform.git
        git branch -M main
        git push -u origin main
        ```

---

## 2️⃣ Deploy to Vercel

1.  **Import Project**:
    *   Go to your [Vercel Dashboard](https://vercel.com/dashboard).
    *   Click **"Add New..."** -> **"Project"**.
    *   Select your `ielts-prep-platform` repository and click **Import**.

2.  **Configure Project**:
    *   **Framework Preset**: Next.js (should be auto-detected).
    *   **Root Directory**: `./` (default).

3.  **Environment Variables (CRITICAL)**:
    *   Expand the **"Environment Variables"** section.
    *   You MUST add the following variables (copy values from your local `.env.local` file):

    | Name | Value Source |
    | :--- | :--- |
    | `NEXT_PUBLIC_SUPABASE_URL` | Your local `.env.local` |
    | `NEXT_PUBLIC_SUPABASE_ANON_KEY` | Your local `.env.local` |
    | `NEXT_PUBLIC_GEMINI_API_KEY` | Your local `.env.local` |

    *   *Tip: You can copy the entire content of `.env.local` and paste it into the first field in Vercel, and it will auto-parse them!*

4.  **Deploy**:
    *   Click **Deploy**.
    *   Wait for the build to complete (usually 1-2 minutes).

---

## 3️⃣ Post-Deployment Setup

### 🔐 Auth Configuration (Supabase)
Your deployed app will have a different URL (e.g., `https://ielts-prep-platform.vercel.app`). You need to tell Supabase about it.

1.  Go to your **Supabase Dashboard** -> **Authentication** -> **URL Configuration**.
2.  Add your Vercel URL to **Site URL** or **Redirect URLs**.
    *   *Example:* `https://ielts-prep-platform.vercel.app/**`
3.  This ensures that email confirmation links and password resets redirect correctly to your live site.

---

## 🎉 Success!

Your app is now live! You can share the URL with anyone.

### Troubleshooting
- **Build Failed?** Check the logs in Vercel. Common issues are type errors (TypeScript).
- **Audio not working?** Ensure your browser allows auto-play or speech synthesis.
- **AI not working?** Verify your `NEXT_PUBLIC_GEMINI_API_KEY` is correct in Vercel settings.
