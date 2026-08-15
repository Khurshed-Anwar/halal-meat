# Agentic Layer — Halal Meat

## Draftable Actions (low risk — auto)
- Normalize phone format on submission
- Detect and lowercase meat type tags
- Pre-fill `area` from address text (future AI)

## Executable After Approval (medium risk)
- Approve submission → create published shop (admin action, server-side)
- Reject submission → mark rejected (admin action)
- Update shop details (admin action)

## Human-Only Actions (high risk)
- Delete a published shop (critical — irreversible)
- Bulk import shops (high — data integrity risk)

## Named Tools
- `create_submission` — public, no auth needed
- `approve_submission` — admin only (v1: no auth, open; lock-down: authenticated admin)
- `reject_submission` — admin only
- `update_shop` — admin only
- `delete_shop` — human-only, never automated

## Audit Log Fields
Every meaningful action logs: `action`, `target_table`, `target_id`, `actor` (user_id or 'anonymous'), `timestamp`, `metadata`.

## v1 vs Later
- **v1:** All actions manual via UI. No automated agent.
- **Later:** Agent auto-cleans submissions and drafts approval suggestions; admin reviews before publish.