# 💡 AppIdea – Social Idea Sharing Platform

A cross-platform social application built with **Flutter and Supabase**, enabling users to publish, discover, and interact with innovative app ideas.

---

## 🚀 Features

- 📝 Publish and browse innovative ideas from the community
- 🔐 Secure user authentication via Supabase Auth
- 🗳️ Voting system with duplicate-prevention validation logic
- 🖼️ Media uploads for user-generated content
- 📱 Responsive UI designed for both Android and iOS
- ⚡ Real-time data handling with Supabase database

---

## 🛠️ Tech Stack

| Layer          | Technology              |
|----------------|-------------------------|
| Frontend       | Flutter (Dart)          |
| Backend / DB   | Supabase                |
| Auth           | Supabase Authentication |
| Storage        | Supabase Storage        |

---

## ⚙️ Prerequisites

- [Flutter SDK](https://flutter.dev/docs/get-started/install) (v3.0 or above)
- A [Supabase](https://supabase.com/) project with the following set up:
  - Authentication enabled
  - `ideas` table in the database
  - Storage bucket for media uploads

---

## 🏃 How to Run

### Step 1 — Clone the Repository

```bash
git clone https://github.com/your-username/appidea.git
cd appidea
```

### Step 2 — Install Dependencies

```bash
flutter pub get
```

### Step 3 — Setup Environment Variables

Create a `.env` file in the root (or configure in `lib/utils/constants.dart`):

```env
SUPABASE_URL=your_supabase_project_url
SUPABASE_ANON_KEY=your_supabase_anon_key
```

### Step 4 — Run the App

```bash
# Android
flutter run

# iOS (macOS only)
flutter run -d ios
```

---

## 🗄️ Supabase Schema

```sql
-- Ideas table
create table ideas (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references auth.users,
  title text,
  description text,
  media_url text,
  votes int default 0,
  created_at timestamp default now()
);
```

---

## 🐛 Troubleshooting

| Issue | Fix |
|---|---|
| Supabase connection error | Double-check `SUPABASE_URL` and `SUPABASE_ANON_KEY` |
| Auth not working | Enable Email/Password provider in Supabase Auth settings |
| Media upload failing | Ensure storage bucket exists and has correct RLS policies |
| Duplicate votes going through | Check voting validation logic in `services/` |
