# PKM Lucky Draw v2.9.5 – Winner NRIC display

## Changes
- Displays winner NRIC as `XXXXXX` followed by the last six digits, directly beneath the winner name.
- Removes the `WINNER SELECTED` placeholder from the winner display.
- Applies to a newly drawn winner and a pending winner restored on page load.
- API participant mapping exposes only a separate `nricLast6` value; the regular participant `nric` field remains masked unless the existing full-data route is used.

## GitHub files to update
Replace these two files in your existing repository with the matching files from this ZIP:
1. `api/index.js`
2. `public/app.js`

Commit both files to the branch connected to Vercel (usually `main`). Vercel should redeploy automatically. No database migration or environment-variable change is required.
