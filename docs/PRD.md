# Halal Meat — Product Requirements

## Problem
People struggle to find nearby shops selling halal beef, mutton, and chicken. There is no simple, browsable directory for halal meat locations with addresses and contact details.

## Target User
General public looking for halal meat shops in their area.

## Core Objects
- **Shop** — a halal meat shop/butchery: name, address, area, city, phone, meat types offered, hours, source, verified status.
- **Submission** — a user-submitted new shop or correction: shop fields + submitter note + review status.

## MVP (v1) — Checklist
- [ ] Browse all shops as a list with name, area, and meat types
- [ ] Shop detail view with full address, phone, hours, meat types
- [ ] Filter by meat type (beef / mutton / chicken)
- [ ] Search by name or area
- [ ] Submit a new shop (anonymous form → pending review)
- [ ] Admin review of submissions (approve → published shop)
- [ ] Seed 4–6 demo shops so the page is alive on first load

## Non-goals (v1)
- No map integration
- No user accounts or login wall
- No geolocation or distance calculation
- No reviews or ratings

## Success Criteria
A visitor opens the site with no login, sees a list of halal meat shops with addresses and phone numbers, filters by chicken, taps a shop, and sees its full contact details. They can also submit a new shop through a form that lands as a pending submission.