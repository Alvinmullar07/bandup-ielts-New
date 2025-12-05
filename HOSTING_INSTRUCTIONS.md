# 🚀 How to Host "BandUp" on Vercel (The Easy Way)

Since `git` is not installed on your command line, we will use the **Manual Upload** method via GitHub Desktop or the Web Interface.

## Option 1: The "Drag & Drop" Method (Easiest)

1.  **Go to GitHub.com**:
    *   Log in to your account.
    *   Click the **+** icon in the top right -> **New repository**.
    *   Name it `bandup-ielts`.
    *   Initialize with a README? **No**.
    *   Click **Create repository**.

2.  **Upload Files**:
    *   On the next screen, look for the link **"uploading an existing file"**.
    *   Click it.
    *   **Drag and drop** all the files from your project folder (`c:\Users\SAHCO\.gemini\antigravity\ruby-cassini-ielts`) into the browser window.
    *   *Note: You might need to do this in batches if there are too many files. Exclude `node_modules` and `.next` folders!*
    *   Commit changes.

## Option 2: Using GitHub Desktop (Recommended)

1.  **Download & Install**: [desktop.github.com](https://desktop.github.com/)
2.  **Login** with your GitHub account.
3.  **Add Local Repository**:
    *   File -> **Add Local Repository**.
    *   Choose the path: `c:\Users\SAHCO\.gemini\antigravity\ruby-cassini-ielts`.
    *   Click **Add Repository**.
4.  **Publish**:
    *   Click **Publish repository** in the top bar.
    *   Name it `bandup-ielts`.
    *   Uncheck "Keep this code private" if you want it public (or keep it checked).
    *   Click **Publish Repository**.

---

## 🚀 Step 2: Connect to Vercel

Once your code is on GitHub:

1.  Go to [vercel.com/new](https://vercel.com/new).
2.  **Import** the `bandup-ielts` repository you just created.
3.  **Configure Project**:
    *   **Framework Preset**: Next.js.
    *   **Root Directory**: `./`.
4.  **Environment Variables** (Copy these from your `.env.local`):
    *   `NEXT_PUBLIC_SUPABASE_URL`
    *   `NEXT_PUBLIC_SUPABASE_ANON_KEY`
    *   `NEXT_PUBLIC_GEMINI_API_KEY`
5.  Click **Deploy**.

---

## 🎉 Done!

Vercel will build your site and give you a live URL (e.g., `https://bandup-ielts.vercel.app`).

### Final Step: Update Supabase
1.  Copy your new Vercel URL.
2.  Go to **Supabase Dashboard** -> **Authentication** -> **URL Configuration**.
3.  Add your Vercel URL to **Site URL** and **Redirect URLs**.
