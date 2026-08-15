# Intelligence Layer — Halal Meat

## Messy Inputs
Submission form is free-text: addresses may be abbreviated, phone formats vary, meat types may be typed as strings instead of multi-select.

## Auto-Structure Schema
When a submission is created:
```json
{
  "meat_types": ["chicken", "beef"],
  "phone_normalized": "+447911123456",
  "area_guess": "Birmingham Central",
  "confidence": 0.6,
  "source": "public_form"
}
```

## Events to Track
- `submission_created` — new shop submitted
- `submission_approved` — admin approves → shop published
- `submission_rejected` — admin rejects
- `shop_viewed` — detail page opened (later: analytics)

## Scoring Rules (rule-based, v1)
- `confidence = 1.0` for seed/admin-created shops
- `confidence = 0.5` for raw public submissions
- `confidence` raised to `0.8` if phone is valid format AND city matches known list (future AI normalization)

## What Gets Ranked
- v1: shops ranked by `created_at DESC` (newest first)
- Later: ranked by verification status (verified > unverified), completeness of fields, and match to user's search query

## v1 vs Later
- **v1:** Rule-based confidence on submission, simple recency sort.
- **Later:** AI address normalization, duplicate detection, auto-flag incomplete submissions, ranked search relevance.