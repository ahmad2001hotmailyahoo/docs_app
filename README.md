# DocsApp: Lightweight Collaborative Document Editor

A small Google Docs-inspired app built for the Ajaia Full Stack Product Engineer assessment.

**Live demo:** [[Link](https://docs-app-7c2m.onrender.com/?tab=owned)]
> Hosted on Render's free tier. The first load may take about a minute while the service wakes up.
**Walkthrough video:** [add URL]

## Features

- Create, rename, edit, save, and reopen documents
- Rich text: bold, italic, underline, headings, bulleted and numbered lists
- Upload a file to create a new editable document (supported: `.txt`, `.md`)
- Share a document with another user (view or edit)
- "Owned by me" and "Shared with me" views
- Persistent storage in PostgreSQL

## Tech Stack

Ruby on Rails, PostgreSQL, TipTap editor (Stimulus + esbuild), Tailwind CSS, RSpec

## Local Setup

**Requirements:** Ruby 3.x, Node 18+, Yarn, PostgreSQL

```bash
git clone https://github.com/ahmad2001hotmailyahoo/docs_app
cd docs_app
bundle install
yarn install
cp .env.example .env        # then set DB_PASSWORD
bin/rails db:create db:migrate db:seed
bin/dev
```

Open http://localhost:3000

## Test Accounts (seeded)

| Name  | Email             |
|-------|-------------------|
| Alice | alice@example.com |
| Bob   | bob@example.com   |
| Carol | carol@example.com |

Login is simulated (pick a user, no password). This is not production auth.

## Running Tests

```bash
bundle exec rspec
```

## Supported Upload Types

`.txt` and `.md` only. Other types are rejected with an error message.

## Project Docs

- [Architecture note](docs/ARCHITECTURE.md)
- [AI workflow note](docs/AI_WORKFLOW.md)
- [SUBMISSION.md](SUBMISSION.md)

## Known Limitations

- No real-time collaboration
- Mock authentication
- [add as you go]