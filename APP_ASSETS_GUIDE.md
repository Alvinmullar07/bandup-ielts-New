# 🎨 App Icon & Splash Screen Setup Guide

## 📱 App Icon (Generated!)

I've created a professional app icon for you. You can see it in the artifacts panel.

### How to Use the Icon:

**Option 1: Automated (Recommended)**
1. Install the Capacitor Assets plugin:
   ```bash
   npm install @capacitor/assets --save-dev
   ```

2. Save the generated icon as `resources/icon.png` (1024x1024)

3. Run the generator:
   ```bash
   npx capacitor-assets generate --iconBackgroundColor '#0ea5e9' --iconBackgroundColorDark '#7c3aed'
   ```

**Option 2: Manual**
Use [Icon Kitchen](https://icon.kitchen/) or [App Icon Generator](https://www.appicon.co/):
1. Upload the generated icon
2. Download all sizes
3. Replace files in:
   - `android/app/src/main/res/mipmap-*/ic_launcher.png`
   - `ios/App/App/Assets.xcassets/AppIcon.appiconset/`

---

## 🌅 Splash Screen

### Create a Simple Splash Screen (HTML/CSS)

I'll create a beautiful splash screen using code since we hit the image generation limit.

**File:** `resources/splash.html`

```html
<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        body {
            margin: 0;
            padding: 0;
            height: 100vh;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            background: linear-gradient(-45deg, #f8fafc, #e0f2fe, #f3e8ff, #f1f5f9);
            background-size: 400% 400%;
            animation: gradient 15s ease infinite;
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
        }
        
        @keyframes gradient {
            0%, 100% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
        }
        
        .logo {
            text-align: center;
            animation: fadeIn 1s ease-in;
        }
        
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        .logo h1 {
            font-size: 72px;
            margin: 0;
            font-weight: 800;
        }
        
        .logo .ielts {
            color: #0284c7;
        }
        
        .logo .prep {
            color: #7c3aed;
        }
        
        .tagline {
            color: #64748b;
            font-size: 18px;
            margin-top: 16px;
            font-weight: 500;
        }
        
        .spinner {
            margin-top: 48px;
            width: 40px;
            height: 40px;
            border: 4px solid #e2e8f0;
            border-top-color: #0ea5e9;
            border-radius: 50%;
            animation: spin 1s linear infinite;
        }
        
        @keyframes spin {
            to { transform: rotate(360deg); }
        }
    </style>
</head>
<body>
    <div class="logo">
        <h1>
            <span class="ielts">IELTS</span><span class="prep">Prep</span>
        </h1>
        <p class="tagline">AI-Powered Learning</p>
    </div>
    <div class="spinner"></div>
</body>
</html>
```

### Configure Capacitor Splash Screen

**Install the plugin:**
```bash
npm install @capacitor/splash-screen
```

**Update `capacitor.config.json`:**
```json
{
  "plugins": {
    "SplashScreen": {
      "launchShowDuration": 2000,
      "launchAutoHide": true,
      "backgroundColor": "#f8fafc",
      "androidScaleType": "CENTER_CROP",
      "showSpinner": false,
      "splashFullScreen": true,
      "splashImmersive": true
    }
  }
}
```

---

## 🎨 Brand Colors Reference

Use these colors consistently across your app:

```css
/* Primary (Blue) */
--primary-50: #f0f9ff
--primary-500: #0ea5e9
--primary-600: #0284c7

/* Secondary (Purple) */
--secondary-500: #8b5cf6
--secondary-600: #7c3aed

/* Accent (Orange) */
--accent-500: #f97316
--accent-600: #ea580c

/* Neutrals */
--slate-50: #f8fafc
--slate-900: #0f172a
```

---

## 📸 Store Screenshots

### Required Sizes:

**Google Play Store:**
- Phone: 1080 x 1920 (minimum 2 screenshots)
- Tablet: 1920 x 1080 (optional)
- Feature Graphic: 1024 x 500

**Apple App Store:**
- iPhone 15 Pro Max: 1290 x 2796
- iPhone 8 Plus: 1242 x 2208
- iPad Pro 12.9": 2048 x 2732

### How to Create Screenshots:

1. **Run your app in emulator**
2. **Navigate to key screens:**
   - Analytics page
   - Vocabulary page
   - Practice page
   - Planner page

3. **Capture with Device Frame:**
   - Use [Screely](https://www.screely.com/)
   - Or [Screenshot.rocks](https://screenshot.rocks/)

4. **Add marketing text:**
   - "Track Your Progress"
   - "AI-Powered Practice"
   - "Personalized Learning"

---

## ✅ Checklist Before Publishing

### Design Assets
- [ ] App icon (1024x1024)
- [ ] Splash screen
- [ ] 5+ screenshots per platform
- [ ] Feature graphic (Google Play)
- [ ] Promotional images

### App Store Listing
- [ ] App name: "IELTS Prep - AI Learning"
- [ ] Short description (80 chars)
- [ ] Full description (4000 chars)
- [ ] Keywords (100 chars for iOS)
- [ ] Category: Education
- [ ] Content rating: Everyone

### Legal
- [ ] Privacy policy URL
- [ ] Terms of service
- [ ] Support email
- [ ] App website

---

## 🚀 Quick Commands

```bash
# Generate all icon sizes
npx capacitor-assets generate

# Update splash screen
npx cap sync

# Build and open in Android Studio
npm run build && npx cap sync && npx cap open android

# Build for iOS (Mac only)
npm run build && npx cap sync && npx cap open ios
```

---

**Your app icon is ready!** Check the artifacts panel to see it. Save it as `resources/icon.png` and run the generator to create all sizes automatically.
