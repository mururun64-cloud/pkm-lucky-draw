# Lucky Draw v2.9.2 - Winner / Spin Again Fix

This package fixes the Lucky Draw runtime issue where the API returns the draw
inside `response.draw` while the frontend expected a flat response.

Fixed:
- Winner name now displays after the wheel finishes.
- Last 4 NRIC digits display as `NRIC: XXXX1234`.
- Prize name displays correctly.
- Draw ID / participant ID are normalized for the frontend.
- `SPIN AGAIN` and `REMOVE NAME & SPIN AGAIN` can find the current draw and reroll.
- API keeps compatibility with both nested and flat draw response formats.
- NRIC remains the only registration uniqueness check; Name and Contact are not checked for duplicates.

Deployment:
1. Replace the project files in the existing GitHub repository with this package.
2. Keep the existing Vercel Environment Variables and Supabase project.
3. Commit to the branch connected to Vercel (`main` in the current setup).
4. Wait for Vercel to deploy.
5. Test: Spin -> winner name + NRIC last 4 -> Spin Again / Remove Name & Spin Again -> next spin.

Do not expose or commit `.env` files or Supabase secret keys.
