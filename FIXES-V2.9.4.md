# PKM Lucky Draw System v2.9.4 — Fixes

## Fixed
- Full Name, NRIC Number and Contact Number are required in public QR registration and staff registration.
- Backend registration validation rejects blank fields, invalid short phone numbers and invalid/too-short NRIC values. This also protects API and Excel-import registration paths.
- Duplicate protection remains NRIC-only per event. Names and phone numbers may be shared.
- Supabase Storage bucket is checked before each first upload and automatically created as a public `lucky-draw` (or the bucket named by `SUPABASE_STORAGE_BUCKET`) when missing.
- Storage upload errors now include the bucket name and actionable configuration guidance.
- Existing database participant records are preserved. Older records without name/contact are labelled `LEGACY REGISTRATION` / `NOT PROVIDED` during migration before database NOT NULL constraints are applied.

## Deploy
1. In Supabase SQL Editor, run `supabase/migration-v2.9.4.sql` against the existing project. This preserves event, prize, participant and draw rows.
2. In Vercel, verify `SUPABASE_URL`, `SUPABASE_SERVICE_ROLE_KEY`, `JWT_SECRET`, and `SUPABASE_STORAGE_BUCKET` (set the last one to `lucky-draw`, or leave it unset to use the default).
3. Ensure `SUPABASE_SERVICE_ROLE_KEY` is the server-side service-role/secret key, not the publishable/anon key. Do not put it in frontend variables.
4. Redeploy the v2.9.4 project to Vercel.
5. Test creating/updating an event with a logo/background and adding a prize picture. Test public and staff registrations with all fields filled, then test each field blank.

## Notes
- Existing historical registrations that lacked a name or contact are retained with the explicit placeholder values above; new registrations cannot omit those fields.
- This archive cannot directly change your live Supabase project or Vercel deployment. The migration and redeployment steps above are required for your live site.
