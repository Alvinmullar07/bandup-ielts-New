# 🧠 Enable Real AI Intelligence

I have upgraded your app to use **Google's Gemini AI** for the Writing Grader! 🚀

This means the feedback is no longer simulated. It will actually read the user's essay and give specific corrections, just like a real examiner.

## 🔑 Action Required: Get Your Free API Key

To make the AI work, you need a free API key from Google.

1.  **Go to Google AI Studio:**
    [https://aistudio.google.com/app/apikey](https://aistudio.google.com/app/apikey)

2.  **Click "Create API Key"**
    *   Select "Create API key in new project" (or existing if you have one).

3.  **Copy the Key**
    *   It will look like a long string of random characters (e.g., `AIzaSy...`).

4.  **Add to Your Project**
    *   Open the file `.env.local` in your project folder.
    *   Add this line:

    ```bash
    NEXT_PUBLIC_GEMINI_API_KEY=your_copied_key_here
    ```

    *(Replace `your_copied_key_here` with the actual key)*

5.  **Restart Your App**
    *   Stop the server (Ctrl+C)
    *   Run `npm run dev` again.

## 📱 For Mobile App (Android)

If you are building the Android app:

1.  Add the key to `.env.local` as above.
2.  Run the build command again:
    ```bash
    npm run build
    npx cap sync android
    ```
3.  The key will be bundled into the app.

---

## ⚠️ Important Note on Security

Since this is a client-side mobile app (static export), the API key is technically visible in the app's code if someone decompiles it.

*   **For Development/Prototype:** This is perfectly fine. The free tier of Gemini is generous.
*   **For Production (App Store):** It is recommended to eventually move this call to a backend server (like Supabase Edge Functions) to hide the key. But for now, this gets you a working AI app immediately!
