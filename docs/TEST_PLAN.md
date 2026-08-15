# Test Plan — Halal Meat

## v1 Success Scenario
1. Open site (no login) → shop list loads with 5 seeded shops
2. Click "Chicken" filter → list shows only shops with chicken
3. Click a shop → detail page shows name, address, phone, hours, meat types
4. Click "Add Shop" in sidebar → submission form loads
5. Fill: name, address, city, phone, select beef + chicken → submit
6. Go to "Pending Review" → see the new submission
7. Click "Approve" → submission moves to approved, new shop appears in directory
8. Go back to shops list → new shop is visible in the list

## Empty States
- **No shops match filter:** Show "No shops found for [meat type]. Try another filter or add a shop."
- **No pending submissions:** Show "No pending submissions. New submissions will appear here."
- **Search no results:** Show "No shops match your search."

## Error States
- **Submit form validation error:** Inline messages for missing name/address/city
- **Server action fails (approve/reject):** Show toast: "Something went wrong. Try again."
- **Page load fails:** Show "Couldn't load shops. Check your connection and refresh."

## Loading States
- Shop list: skeleton cards while fetching
- Shop detail: spinner while loading
- Submission: button disabled + spinner while submitting

## Partial States
- Shop with no phone: show "Phone not provided" in place of number
- Shop with no hours: show "Hours not available" in place of hours text