# LIFEOS

A responsive personal wellbeing and life-management web app. The initial release focuses on daily planning, goals, habits, personal finance, journaling and a personal profile.

## Design

- Black and charcoal foundation
- Deep maroon accent
- White and muted-grey typography
- Responsive desktop sidebar and mobile bottom navigation
- Installable Progressive Web App (PWA)

## Features in this release

- Personal dashboard with six-month income/expense chart
- Daily task list with due dates, categories and priorities
- Goal tracking with editable progress
- Habit tracking with daily completion
- KES income and expense records
- Opening balance and automatically calculated balance
- Transaction search and CSV export
- Private journal
- JSON backup and restore
- Offline app-shell caching
- Optional Supabase authentication and cross-device data sync

## Run locally

This is a static web app. Serve the repository root with any static web server. For example:

~~~bash
npx serve .
~~~

Open the local URL in a browser. For PWA installation and service-worker support, use HTTPS in production or localhost during development.

## Cross-device sync setup

Local browser storage is device-specific. To sync data between a laptop and phone:

1. Create a Supabase project.
2. Open the Supabase SQL Editor.
3. Run the SQL file at supabase/schema.sql.
4. In LIFEOS, open **Settings & sync**.
5. Enter the Supabase project URL and the public anon/publishable key.
6. Enter your email and request a magic sign-in link.
7. Sign in with the same email on each device.

The app stores the Supabase URL and public client key in the current browser. Never use a Supabase service-role key in the frontend. Row Level Security ensures each authenticated user can access only their own LIFEOS row.

The first device to sign in creates the cloud record if none exists. Keep a JSON backup before switching devices or importing another data set.

## Data and privacy notes

- Without Supabase configured, data is saved in localStorage on the current browser only.
- With Supabase configured and authenticated, the app syncs the user's personal data to their own row.
- Use a strong email account and secure device access.
- Export a JSON backup periodically.
- This initial release is a personal productivity tool, not a medical, banking or regulated financial service.

## Deployment

The repository can be deployed as a static site on Vercel, Netlify, GitHub Pages or another static host. Publish the repository root. Configure the host to serve index.html at / and serve sw.js from the site root so the PWA can register correctly.

## Roadmap

- Monthly category budgets
- Multiple cash / M-PESA / bank accounts
- Academic and career planning
- Document vault
- Opportunity discovery
- Expanded wellbeing tools
- More granular cloud records and conflict-aware sync
