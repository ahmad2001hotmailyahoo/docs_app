# AI Workflow Note

## Tools used
Claude, for planning, code, debugging, deployment and documentation drafts.

## Where AI sped up the work
- Breaking down the brief and choosing Rails with PostgreSQL
- Data model, models, seeds and mock login
- TipTap editor with autosave, sharing popup and file import
- Diagnosing setup and deployment errors

## What I changed or rejected
- Chose Rails over the suggested Next.js, as I know it better
- Rejected a sharing panel below the editor because it needed scrolling; changed it to a Share button with a popup
- Replaced the blank 404 with a friendly "Document not available" page and a link back, keeping the 404 status
- Limited uploads to .txt and .md instead of adding .docx

## Problems found and fixed
- Generated migration and model looked for an "owners" table and class
- Node 18 was too old for Tailwind, locally and in Docker
- json 3.x was incompatible with my Rails version, so I pinned 2.x
- A duplicate set_document method, left after merging AI code, caused 403 errors on save
- Production config still expected separate Solid databases

## How I verified
- Checked seeds and access levels in the Rails console
- Checked deploy logs until the app started
- Manual smoke tests:
  1. Formatting and content persist after refresh
  2. .md and .txt files import; a .pdf is rejected
  3. A view-only user sees the shared document but cannot edit it
  4. A user without access sees "Document not available"