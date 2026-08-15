# Architecture — Halal Meat

## Stack
- Next.js (App Router) + Supabase (Postgres) + Vercel
- TailwindCSS for UI

## Build Now vs Later
**Now:** Shop directory (list + detail + filter + search), submission form, admin review.
**Later:** Map view, user accounts, geolocation, reviews, AI-assisted submission cleaning.

## Key User Flow (Browse + Submit)
1. Visitor lands on homepage → sees shop list (seeded + approved submissions)
2. Filters by meat type or searches by area
3. Taps a shop → detail card with address, phone, hours, meat types
4. Taps "Add a shop" → fills submission form → saved as pending
5. Admin reviews pending → approves → shop appears in directory

## Nav Shell
Multi-page app: persistent left sidebar on desktop (All Shops, Add Shop, Pending Review), collapses to hamburger on mobile.

## Layer Plan
1. **Data layer** (`lib/data/shops.ts`, `lib/data/submissions.ts`) — all Supabase reads/writes, one place.
2. **Server logic** (`app/actions/`) — createSubmission, approveSubmission, rejectSubmission server actions.
3. **UI** (`app/(pages)/`) — list, detail, submit, review pages.
4. **AI module** (`lib/ai/`) — later: auto-clean submission addresses (v2).

The core directory + submission works fully without AI. AI only helps clean/normalize submissions later.

## Repo Structure
```
lib/data/          # DB access (shops, submissions)
lib/ai/            # future AI cleaning
app/actions/        # server actions
app/(pages)/shops/  # list + detail
app/(pages)/submit/ # submission form
app/(pages)/review/ # admin review
components/         # ShopCard, FilterBar, ShopDetail, SubmitForm
tests/              # beside each feature
```

## Module Map
| Module | Responsibility | Owns | Build Order |
|--------|---------------|------|-------------|
| shops | List, filter, search, detail of approved shops | shops table | 1 |
| submissions | Accept + store user-submitted shops | submissions table | 2 |
| review | Admin approve/reject pending submissions | submissions + shops | 3 |