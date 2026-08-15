# Data Model — Halal Meat

## Table: `shops`
Published halal meat shops.

| Field | Type | Notes |
|-------|------|-------|
| id | uuid PK | default gen_random_uuid() |
| user_id | uuid | nullable, for future owner scoping |
| name | text not null | shop name |
| address | text not null | full street address |
| area | text | neighborhood/district |
| city | text not null | city name |
| phone | text | contact number |
| meat_types | text[] | ['beef','mutton','chicken'] |
| hours | text | opening hours (free text) |
| source | text | 'seed' / 'submission' / 'admin' |
| confidence | numeric | 1.0 for seed/admin, lower for AI-cleaned |
| review_status | text | 'published' (approved shops) |
| created_at | timestamptz | default now() |

## Table: `submissions`
User-submitted new shops awaiting review.

| Field | Type | Notes |
|-------|------|-------|
| id | uuid PK | |
| user_id | uuid | nullable |
| name | text not null | |
| address | text not null | |
| area | text | |
| city | text not null | |
| phone | text | |
| meat_types | text[] | |
| hours | text | |
| submitter_note | text | extra info from submitter |
| source | text | 'public_form' |
| confidence | numeric | default 0.5 |
| review_status | text | 'pending' / 'approved' / 'rejected' |
| created_at | timestamptz | default now() |

## Relationships
- On approval: a submission's fields are copied into a new `shops` row with `source='submission'`, `review_status='published'`. The submission row's `review_status` is set to `'approved'`.
- No FKs in v1 (demo-first, no auth). Lock-down sprint adds `user_id` scoping.

## RLS
- Both tables: permissive v1 policies (select + write open). Lock-down replaces with owner-scoped policies.
- Public reads `shops` where `review_status='published'`. Anyone can create `submissions`.