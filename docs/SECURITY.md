# Security — Halal Meat

## Secret Handling
- Supabase URL + anon key: public-safe, exposed via `NEXT_PUBLIC_SUPABASE_URL` and `NEXT_PUBLIC_SUPABASE_ANON_KEY`.
- Supabase service role key: server-only, never in frontend. Used only in server actions.
- No other secrets in v1.

## Permission Model
- **v1 (demo-first):** RLS enabled with permissive policies — anyone can read published shops and create submissions. No login required.
- **Lock-down (later sprint):** Add Supabase Auth. Shops editable by authenticated admins only. Submissions still open to public. RLS policies become owner-scoped using `auth.uid()`.

## Approved-Tools Rule
- Only named server actions interact with the DB: `create_submission`, `approve_submission`, `reject_submission`, `update_shop`, `delete_shop`.
- No raw SQL or generic `run_any` in the frontend.
- All writes go through `lib/data/` layer.

## Audit Principle
- Every approve/reject/delete logs to `audit_logs` table with actor, action, target, timestamp.
- Submissions store `source` and `confidence` so every published shop is traceable to its origin.