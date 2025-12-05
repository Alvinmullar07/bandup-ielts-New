# 🚀 Supabase Backend - Complete Setup Guide

## ✅ What's Been Created

I've built a complete, production-ready backend for your IELTS app!

### Files Created:
1. ✅ `supabase/schema.sql` - Complete database schema
2. ✅ `lib/auth-context.tsx` - Authentication provider
3. ✅ `lib/database.ts` - Database helper functions
4. ✅ `app/login/page.tsx` - Beautiful login page
5. ✅ `app/auth/callback/route.ts` - OAuth callback handler

---

## 📊 Database Schema Overview

### Tables Created (11 total):
1. **profiles** - User profiles (extends Supabase auth)
2. **study_sessions** - Track all study activities
3. **vocabulary_progress** - Vocabulary learning progress
4. **speaking_submissions** - AI speaking practice results
5. **writing_submissions** - AI writing practice results
6. **community_posts** - Discussion forum posts
7. **post_replies** - Replies to posts
8. **study_groups** - Study group listings
9. **study_group_members** - Group membership
10. **achievements** - User achievements/badges
11. **user_analytics** - Daily analytics data

### Features Included:
- ✅ Row Level Security (RLS) on all tables
- ✅ Automatic profile creation on signup
- ✅ Indexes for performance
- ✅ Triggers for auto-updates
- ✅ Secure policies (users can only see their own data)

---

## 🔧 Setup Steps (15 minutes)

### Step 1: Create Supabase Project
1. Go to [database.new](https://database.new)
2. Sign in with GitHub
3. Click "New Project"
4. Fill in:
   - **Name:** IELTS Prep Platform
   - **Database Password:** (save this!)
   - **Region:** Choose closest to you
5. Click "Create new project"
6. Wait ~2 minutes for setup

### Step 2: Run the Database Schema
1. In Supabase dashboard, click "SQL Editor" (left sidebar)
2. Click "New Query"
3. Open `supabase/schema.sql` from your project
4. Copy ALL the SQL code
5. Paste into Supabase SQL Editor
6. Click "Run" (bottom right)
7. ✅ You should see "Success. No rows returned"

### Step 3: Get Your API Keys
1. Click "Project Settings" (gear icon, bottom left)
2. Click "API" in the sidebar
3. You'll see:
   - **Project URL** (looks like: `https://xxxxx.supabase.co`)
   - **anon public** key (long string starting with `eyJ...`)
4. Copy both of these

### Step 4: Add Keys to Your App
1. Create a file named `.env.local` in your project root
2. Add these lines (replace with your actual keys):

```bash
NEXT_PUBLIC_SUPABASE_URL=https://your-project-id.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

3. Save the file
4. Restart your dev server

### Step 5: Enable Google Authentication (Optional)
1. In Supabase dashboard, go to "Authentication" → "Providers"
2. Find "Google" and click "Enable"
3. You'll need:
   - **Client ID** (from Google Cloud Console)
   - **Client Secret** (from Google Cloud Console)
4. Follow [this guide](https://supabase.com/docs/guides/auth/social-login/auth-google) to get them
5. Save the provider settings

### Step 6: Test the Connection
1. Run your app: `npm run dev`
2. Visit: `http://localhost:3000/login`
3. Try signing up with email
4. Check Supabase dashboard → "Authentication" → "Users"
5. You should see your new user!

---

## 🎯 How to Use the Database

### Example: Save Speaking Practice

```typescript
import { saveSpeakingSubmission } from '@/lib/database';
import { useAuth } from '@/lib/auth-context';

// In your component
const { user } = useAuth();

const saveResult = async () => {
  await saveSpeakingSubmission({
    user_id: user!.id,
    question_id: 1,
    question_text: "What do you do?",
    transcript: "I am a software engineer...",
    duration_seconds: 120,
    band_score: 7.5,
    fluency_score: 7.5,
    coherence_score: 7.5,
    vocabulary_score: 7.5,
    grammar_score: 7.5,
    feedback: {
      strengths: ["Good pace", "Clear pronunciation"],
      improvements: ["Use more complex sentences"]
    }
  });
};
```

### Example: Get User Analytics

```typescript
import { getUserAnalytics } from '@/lib/database';
import { useAuth } from '@/lib/auth-context';

const { user } = useAuth();

const analytics = await getUserAnalytics(user!.id, 30); // Last 30 days
console.log(analytics);
```

### Example: Protect a Page (Require Login)

```typescript
"use client";

import { useAuth } from '@/lib/auth-context';
import { useRouter } from 'next/navigation';
import { useEffect } from 'react';

export default function ProtectedPage() {
  const { user, loading } = useAuth();
  const router = useRouter();

  useEffect(() => {
    if (!loading && !user) {
      router.push('/login');
    }
  }, [user, loading, router]);

  if (loading) return <div>Loading...</div>;
  if (!user) return null;

  return <div>Protected content</div>;
}
```

---

## 📚 Available Database Functions

All functions are in `lib/database.ts`:

### User Profile:
- `getProfile(userId)` - Get user profile
- `updateProfile(userId, updates)` - Update profile

### Study Sessions:
- `createStudySession(session)` - Log study activity
- `getStudySessions(userId, limit)` - Get recent sessions

### Vocabulary:
- `saveVocabularyProgress(progress)` - Save word progress
- `getVocabularyProgress(userId)` - Get all vocabulary

### Speaking:
- `saveSpeakingSubmission(submission)` - Save AI analysis
- `getSpeakingSubmissions(userId, limit)` - Get history

### Writing:
- `saveWritingSubmission(submission)` - Save essay analysis
- `getWritingSubmissions(userId, limit)` - Get history

### Community:
- `getCommunityPosts(category, limit)` - Get posts
- `createCommunityPost(post)` - Create post
- `likePost(postId)` - Like a post

### Study Groups:
- `getStudyGroups(limit)` - Get all groups
- `joinStudyGroup(groupId, userId)` - Join group

### Analytics:
- `getUserAnalytics(userId, days)` - Get analytics
- `saveUserAnalytics(analytics)` - Save daily stats

### Achievements:
- `getUserAchievements(userId)` - Get achievements
- `unlockAchievement(achievement)` - Unlock new achievement

---

## 🔒 Security Features

### Row Level Security (RLS):
- ✅ Users can only see their own data
- ✅ Community posts are public
- ✅ Profiles are public (for community features)
- ✅ All other data is private

### Authentication:
- ✅ Email/Password signup
- ✅ Google OAuth (optional)
- ✅ Automatic profile creation
- ✅ Secure session management

---

## 🚀 Next Steps

### Immediate:
1. ✅ Create Supabase project
2. ✅ Run schema.sql
3. ✅ Add API keys to .env.local
4. ✅ Test login page

### This Week:
1. ⏳ Update AI Speaking to save results
2. ⏳ Update AI Writing to save results
3. ⏳ Update Analytics to use real data
4. ⏳ Add user profile page

### Next Week:
1. ⏳ Enable Google sign-in
2. ⏳ Add real community posts
3. ⏳ Implement achievements system
4. ⏳ Add progress tracking

---

## 📊 Database Diagram

```
┌─────────────┐
│   profiles  │ (User data)
└──────┬──────┘
       │
       ├──────► study_sessions (Activity log)
       ├──────► vocabulary_progress (Words learned)
       ├──────► speaking_submissions (AI results)
       ├──────► writing_submissions (AI results)
       ├──────► community_posts (Forum posts)
       ├──────► study_group_members (Group membership)
       ├──────► achievements (Badges earned)
       └──────► user_analytics (Daily stats)
```

---

## 🎉 What You Have Now

### Complete Backend:
- ✅ PostgreSQL database (production-ready)
- ✅ Authentication (email + Google)
- ✅ 11 tables with relationships
- ✅ Row Level Security
- ✅ Helper functions for all features
- ✅ Beautiful login page

### Ready to Store:
- ✅ User profiles and settings
- ✅ AI speaking practice results
- ✅ AI writing practice results
- ✅ Vocabulary progress
- ✅ Study sessions and time
- ✅ Community posts and replies
- ✅ Study groups
- ✅ Achievements
- ✅ Analytics data

---

## 🆘 Troubleshooting

### "Missing Supabase environment variables"
- Make sure `.env.local` exists
- Check that keys start with `NEXT_PUBLIC_`
- Restart dev server after adding keys

### "Row Level Security policy violation"
- Make sure user is logged in
- Check that `user_id` matches logged-in user
- Verify RLS policies in Supabase dashboard

### "Failed to fetch"
- Check Supabase project is running
- Verify API URL is correct
- Check internet connection

---

## 📞 Quick Reference

**Supabase Dashboard:** [app.supabase.com](https://app.supabase.com)
**Documentation:** [supabase.com/docs](https://supabase.com/docs)
**Schema File:** `supabase/schema.sql`
**Database Functions:** `lib/database.ts`
**Auth Context:** `lib/auth-context.tsx`
**Login Page:** `app/login/page.tsx`

---

**Your backend is ready! Just add your API keys and you're live!** 🚀
