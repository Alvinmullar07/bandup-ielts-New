# 📱 IELTS Prep Platform - Mobile App Implementation Plan

## Executive Summary
To transition the IELTS Prep Platform from a web application to a native mobile app suitable for the Apple App Store and Google Play Store, we will utilize **Capacitor**. This allows us to leverage the existing Next.js codebase while accessing native device features (Camera, Push Notifications, Haptics).

---

## 📅 Phase 1: Mobile-First UX Refinement
*Goal: Ensure the app "feels" native and passes Apple's strict Human Interface Guidelines.*

### 1.1 Viewport & Safe Areas
- **Action:** Update `viewport` meta tag to prevent zooming.
- **Action:** Implement `safe-area-inset` CSS variables to handle iPhone Notches and Android Gesture bars.
- **Code:**
  ```css
  padding-top: env(safe-area-inset-top);
  padding-bottom: env(safe-area-inset-bottom);
  ```

### 1.2 Touch Interactions
- **Action:** Remove 300ms tap delay.
- **Action:** Add active states to all buttons (visual feedback when pressed).
- **Action:** Replace hover effects with touch-friendly alternatives.

### 1.3 Navigation
- **Action:** Convert the Sidebar into a **Bottom Tab Bar** for mobile devices. This is the standard for mobile apps.
- **Action:** Implement "Pull to Refresh" functionality.

---

## 🛠 Phase 2: Capacitor Integration
*Goal: Wrap the web app into a native container.*

### 2.1 Setup
- **Action:** Install Capacitor in the project.
  ```bash
  npm install @capacitor/core @capacitor/cli @capacitor/ios @capacitor/android
  npx cap init
  ```

### 2.2 Native Features
- **Push Notifications:** Integrate `@capacitor/push-notifications` for study reminders.
- **Haptics:** Use `@capacitor/haptics` to vibrate on success/error (e.g., completing a quiz).
- **Storage:** Use `@capacitor/preferences` for persistent login sessions.

### 2.3 Build Process
- **Action:** Configure `next.config.js` for static export (`output: 'export'`).
- **Action:** Sync build folder to native projects (`npx cap sync`).

---

## ☁️ Phase 3: Backend & Data Strategy
*Goal: Replace hardcoded data with real, synchronized user data.*

### 3.1 Database Provider
- **Recommendation:** **Supabase** (Open source Firebase alternative).
- **Why:** Excellent free tier, built-in Authentication, and PostgreSQL database.

### 3.2 Authentication
- **Requirement:** Apple requires "Sign in with Apple" if you offer other social logins.
- **Action:** Implement Supabase Auth with Google and Apple providers.

### 3.3 Data Sync
- **Action:** Create database tables for:
  - `users` (profiles, goals)
  - `study_sessions` (time tracking)
  - `test_results` (scores, accuracy)
- **Action:** Fetch this data in `AnalyticsPage` instead of using the hardcoded `userData` object.

---

## 🚀 Phase 4: Store Deployment
*Goal: Pass review and launch.*

### 4.1 Assets
- **Icons:** Generate all required sizes (1024x1024 source).
- **Splash Screen:** Create a branded launch screen that matches the app's background color.

### 4.2 Compliance (Crucial)
- **Account Deletion:** You MUST allow users to delete their account from within the app.
- **Privacy Policy:** Host a privacy policy page on the web version.
- **EULA:** End User License Agreement.

### 4.3 CI/CD (Optional but Recommended)
- **Tool:** **EAS Build** or **Appflow** to automate building .ipa (iOS) and .apk (Android) files.

---

## 📝 Immediate Next Steps
1.  **Refactor Navigation:** Create a `MobileNav` component.
2.  **Install Capacitor:** Initialize the native project.
3.  **Connect Supabase:** Set up the real database.
