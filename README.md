# Campus Event Hub

A medium-level Web Technology mini project for managing college events.

## Features included

- Responsive student-facing event discovery page
- Search events by title, description, venue, organizer, or category
- Category filtering and sorting
- Event registration form with basic validation
- My Registrations page
- Organizer dashboard with event create, edit, and delete
- Dashboard statistics and seat count
- Browser localStorage persistence (works without a backend)
- Supabase starter SQL schema
### project link https://ravikumar-2102.github.io/campus_Event/
## Run locally

1. Extract `Campus_Event_Hub.zip`.
2. Open the extracted `Campus_Event_Hub` folder in VS Code.
3. Open `index.html` in a browser, or use the VS Code **Live Server** extension.
4. Try registering for an event.
5. Open **Manage events** to create, edit, or delete events.

No npm installation is required.

## Demo data and storage

This version works immediately using browser `localStorage`. The events and registrations are saved in the browser where the site is opened. This is useful for demonstrating the frontend, but it is **not a shared online database**. Different users or browsers will not see each other's registrations.

The Organizer / Manage Events screen is a demonstration screen, not a secured admin login. Do not publish it as a production admin panel without adding authentication and role-based access control.

## Supabase database setup

1. Create a project at https://supabase.com.
2. Open **SQL Editor** in the Supabase dashboard.
3. Copy all contents from `supabase.sql` and run it.
4. The SQL creates `events` and `registrations` tables and basic Row Level Security policies.
5. To make the site use Supabase, integrate the Supabase JavaScript client in `app.js`, replace localStorage reads/writes with database queries, and add Supabase Auth.
6. Add an admin role and restrictive policies before allowing event create/update/delete operations.

Important: Never put the Supabase `service_role` key in frontend code. Only the public anon/publishable key belongs in a browser app, together with suitable Row Level Security policies.

## Project structure

```text
Campus_Event_Hub/
├── index.html
├── styles.css
├── app.js
├── supabase.sql
└── README.md
```

## Suggested viva points

- HTML structures the pages and forms.
- CSS provides responsive layout and visual design.
- JavaScript handles searching, filtering, form validation, registration, CRUD operations, and UI updates.
- localStorage keeps demo data after page refresh.
- Supabase can provide cloud database storage, authentication, and Row Level Security.
