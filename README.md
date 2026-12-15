# Aurelia Grand Hotel — Management System

Clean, page-by-page Django application for hotel operations with role-based dashboards, dedicated CRUD pages, installable PWA support, and PostgreSQL integration.

## Local Development

1. Copy `.env.example` to `.env` (use `DB_ENGINE=sqlite` for instant local run, or `DB_ENGINE=postgresql` with local PostgreSQL).
2. Run migrations and seed demo data:
   ```bash
   python manage.py migrate
   python manage.py seed_hotel
   python manage.py runserver
   ```
3. On Windows, double-click `Start Aurelia Hotel App.bat` to launch the server and open the app directly.

## Cloud Deployment (Render — Free PostgreSQL + HTTPS Link)

1. Push this project folder to a GitHub repository (`.gitignore` excludes `.venv`, `.env`, and `db.sqlite3`).
2. In [Render](https://render.com), click **New + -> Blueprint** and connect your GitHub repository.
3. Render automatically reads `render.yaml`, creates the PostgreSQL database (`aurelia-hotel-db`), runs migrations + `seed_hotel`, collects static assets with WhiteNoise, and serves the app via `gunicorn`.
4. Share the generated `https://...onrender.com` URL with anyone — users can log in from any phone or computer and install it as a PWA.

## Seeded Demo Credentials

All seeded accounts use password **`Hotel@2026`**:
- Admin: `admin`
- Manager: `manager`
- Receptionist: `receptionist`
- Staff: `staff`
- Customer: `customer`
