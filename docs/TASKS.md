# Tasks — Halal Meat

## Sprint 1 — Database + Shop Directory (v1 core)
**Goal:** Working, demoable shop directory with seeded data — no login.
- [ ] Create Supabase tables: `shops`, `submissions`, `audit_logs` + seed 5 demo shops
- [ ] `lib/data/shops.ts` — listShops, getShop, filterByMeatType, searchShops
- [ ] Shops list page with filter bar (beef/mutton/chicken) + search input
- [ ] Shop detail page (address, phone, hours, meat types)
- [ ] Left sidebar nav (All Shops, Add Shop, Pending Review) — hamburger on mobile
- [ ] Loading, empty, error states on all pages
**DoD:** Visitor opens site with no login, sees 5 seeded shops, filters by chicken, taps a shop, sees full contact details.

## Sprint 2 — Submission + Review (v1 functional milestone)
**Goal:** End-to-end submit → review → publish flow.
- [ ] `lib/data/submissions.ts` — createSubmission, listPending, approveSubmission, rejectSubmission
- [ ] `app/actions/` — server actions for submit, approve, reject
- [ ] Submission form page with validation
- [ ] Pending review page — list pending, approve/reject buttons
- [ ] On approve → copy fields to `shops`, set submission 'approved'
- [ ] Audit log on approve/reject
- [ ] Test: submit a new shop → review → approve → appears in directory
**DoD:** User submits a shop via form → admin sees it pending → approves → it shows in the shops list. Full end-to-end works.

## Sprint 3 — Polish + Edge Cases
**Goal:** Production-ready demo.
- [ ] Empty states: no shops for filter, no pending submissions
- [ ] Error handling: failed submit, failed approve
- [ ] Mobile responsive pass on all pages
- [ ] SEO: page titles, meta descriptions
- [ ] Copy review on all buttons/labels
**DoD:** All five UI states (loading, empty, partial, error, ready) work on every page. Mobile layout clean.

## Sprint 4 — Lock It Down (auth + RLS)
**Goal:** Secure the app before real users.
- [ ] Add Supabase Auth (signup/login)
- [ ] RLS: replace permissive policies with owner-scoped (auth.uid() = user_id)
- [ ] Admin role check for review/approve/reject actions
- [ ] Submissions remain public-create but admin-read
- [ ] Test: unauthenticated user can browse + submit but not review
**DoD:** Anonymous users can browse and submit. Only authenticated admins can approve/reject. RLS enforced.

## Simple Gantt
```
S1: ████ Database + Directory
S2: ████ Submission + Review (v1 functional)
S3: ██ Polish
S4: ██ Lock Down
```