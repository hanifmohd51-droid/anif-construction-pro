# ANIF CONSTRUCTION TAKEOFF PRO v1.0
## Setup
1. Create a Supabase project. Run supabase.sql once in SQL Editor. Enable email authentication and set the site URL to your Vercel domain.
2. Upload the contents of this folder to a GitHub repository. Import it in Vercel as a Next.js project (Node 22 recommended).
3. Set the environment variables shown in .env.example in Vercel. Never expose the OpenAI key to the browser. Deploy.
4. For local development: copy .env.example to .env.local, fill values, run npm install then npm run dev.
## Workflow
Upload PDF, select Calibrate, click two endpoints of a known dimension, enter its length in metres, Finish. Select Length, Area, Volume or Count, click points, set description/rate/thickness and Finish. Area closes the polygon automatically; use a simple non-self-intersecting polygon. Recalibrate every page. Manual quantities are also supported. Export Excel or print to PDF. Login to save BQ records in Supabase.
## Scope and limitations
This is an initial source-code MVP, not a certified QS system. AI reviews a rendered page and suggests items; it does not automatically trace or verify quantities. PDF files and measurement geometry are not persisted, only BQ records. No team sharing, dedicated BBS, earthwork cross-section, official JKR/JPS rate library or drawing zoom yet. Enter verified rates manually. Check scale and quantities independently, especially distorted scans. AI sends a page image to OpenAI; obtain permission for confidential drawings. Before public launch add per-user AI quotas/rate limiting, billing controls and stronger project management. Build and deployment require npm dependencies and live service credentials; no live integration test has been performed.

## v2 modules
AI review now returns candidate quantities requiring confirmation. Rate Library imports user-supplied verified rates; no official JKR/JPS data included. BBS uses developed bar length and nominal d²/162 mass. Earthwork uses average end areas entered by user. Team sharing uses registered emails and owner/editor/viewer RLS. Run the entire updated supabase.sql on the existing database. BBS detail, rates and section inputs are session-only; BQ results can be saved to cloud. Export details before leaving. AI cannot guarantee detection of all drawing elements. Build, live AI and database policies require deployment testing.
