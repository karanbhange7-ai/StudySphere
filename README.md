# KARAN.DEV × StudentVerse — Complete Digital Ecosystem

**Designed & Developed by Karan Popat Bhange** — Pune, Maharashtra, India
*Tagline: Designing Ideas. Building Experiences.*

Two connected products on **one shared backend**:

1. **KARAN.DEV** — premium 3D developer portfolio & professional website (Next.js)
2. **StudentVerse** — complete student learning platform on **web, Android and iOS** (Expo / React Native mobile app included)

## Repository layout

```
apps/
  mobile/            # STUDENTVERSE — Expo Router + TypeScript (Android & iOS)
packages/
  shared/            # Shared TS contracts (User, UserSettings, Playlist, … + Firestore collection map)
  firebase/          # firestore.rules, storage.rules, indexes, firebase.json, functions/ (OTP, admin claims, push, mail)
src/                # Web app (Next.js App Router) — pages, components, lib, db
  app/api/           # Shared REST backend used by BOTH web and mobile
  db/schema.ts       # Drizzle schema (13+ tables) — see docs/DATABASE.md
docs/               # DATABASE.md, DEPLOYMENT.md, MOBILE-BUILD.md, TESTING.md
.env.example
```

## Quick start (web + backend)

```bash
cp .env.example .env        # set DATABASE_URL, APP_URL
npx drizzle-kit push
npm run dev                 # or: npm run build && npm start
```

**Demo accounts**

| Role | Email | Password |
|---|---|---|
| Admin (Karan) | `admin@karan.dev` | `Karan@2026` |
| Student | `demo@studentverse.app` | `demo1234` |

Emails (OTP codes, reset links) land in the **dev inbox** at `/dev/inbox` while no SMTP provider is configured (`DEV_INBOX_ENABLED`).

## Quick start (mobile)

```bash
cd apps/mobile
npm install
echo 'EXPO_PUBLIC_API_URL=https://YOUR-WEB-APP.example.com' > .env
npx expo start              # Android/iOS builds: see docs/MOBILE-BUILD.md
```

## Feature map

**Portfolio:** 3D hero (BUILD. CREATE. INNOVATE.), About (journey, education timeline: Guruvarya R.P. Sabnis Vidyamandir → Government Polytechnic Pune, philosophies, goals), Skills (Established vs Currently Learning), Projects with case studies + admin CRUD, Contact (validated, honeypot, rate-limited).

**StudentVerse (web + mobile, shared account):** dashboard with streaks/goals/announcements, courses, study materials, assignment manager, timetable, calendar, exam prep with live countdowns, AI study assistant (secure backend; LLM key optional & server-side only), community (posts/likes/replies/report), achievements, **13-playlist YouTube Learning Hub** (official embeds), notes editor, bookmarks, recently viewed, global search, notifications, public profiles (`/u/<username>`).

**Settings (synced web ↔ mobile):** account (profile, username, bio, photo, phone, password change, data export, delete account, Google connection status), appearance (dark/light/system, accent, font size, density, animations, reduced motion), privacy & security (**real email-OTP 2FA**, active sessions, sign-out-everywhere), notifications, learning preferences (subjects, **English/Marathi/Hindi**, daily goal, format, accessibility), app (cache, help, feedback, licenses, about, logout).

**Admin (server-side role only):** users & roles, projects, playlists, courses, materials, assignments, announcements, **support tickets with replies**, community moderation, contact messages, activity audit logs.

## Security
bcrypt passwords · hashed single-use OTPs (10-min expiry, 5 attempts, 60s cooldown) · hashed single-use reset tokens (15 min) · httpOnly sessions · server-side admin authorization · rate limiting · input validation · no secrets in client code. Firebase rules/functions/App-Check artifacts provided for the Firebase deployment path.

## Honest status
- Firebase, SMTP, SMS and push are **not connected** in this environment (no credentials): equivalent security is implemented on PostgreSQL with a clearly-labelled dev inbox; every integration point is marked in UI and docs.
- Mobile app source is complete and buildable with Expo, but **no store build has been executed and nothing is published** to Play Store / App Store.
- AI assistant runs rule-based prototype replies unless `AI_API_KEY` is configured server-side.
