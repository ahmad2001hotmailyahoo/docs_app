
# Architecture

## Overview

A Rails 8 app with PostgreSQL. The TipTap editor runs through Stimulus and esbuild, styled with Tailwind. Deployed with Docker on Render, with the database on Neon.

## Data model

- users: seeded demo accounts
- documents: title, content, owner
- shares: document, user, permission (view or edit)

## Priorities

1. A reliable create, edit, save and reopen flow
2. Server-side access checks for sharing
3. A working deployment

## Trade-offs

- Mock login instead of real authentication
- Only .txt and .md uploads
- In-memory cache and jobs, to keep one database
- No real-time collaboration
