# Ameer Sohail Portfolio Website

Production-ready Ruby on Rails 8 portfolio web application with:

* Ruby on Rails 8.1
* PostgreSQL
* Docker + Docker Compose
* Bootstrap 5 and responsive UI
* Hotwire (Turbo + Stimulus)
* Rails Admin for content management
* Devise authentication for admin users
* Active Storage for uploads
* Action Text rich text blog editor
* RSpec testing support

## Local Setup

1. Install dependencies:
   * Ruby 3.4.2
   * Docker Engine & Docker Compose

2. Build and run the app with Docker:

```bash
docker compose up --build
```

3. Open the site in your browser:

```text
http://localhost:3000
```

## Admin Panel

Visit `/admin` to access Rails Admin. Use these default credentials if not overridden:

* Email: `admin@ameersohail.dev`
* Password: `SuperSecret123!`

Set `ADMIN_EMAIL` and `ADMIN_PASSWORD` in the environment or Docker Compose if you want custom credentials.

## Database and Seed Data

The Docker startup command already runs `db:create`, `db:migrate`, and `db:seed`.

If you need to run manually:

```bash
bundle exec rails db:create db:migrate db:seed
```

## Key Features

* Home, About, Experience, Skills, Projects, Achievements, Blog, Contact pages
* Admin-managed Projects, Experiences, Skills, Certifications, Achievements, Testimonials, Blog Posts, Site Settings, and Contact Messages
* Contact form with email integration
* Dark/Light mode toggle
* SEO-friendly routes and metadata support
* Docker Compose development stack with PostgreSQL and Redis

## Production Deployment

1. Build the production image:

```bash
docker build -t ameer_portfolio .
```

2. Run the app with environment variables configured for production.

3. Ensure `DATABASE_URL`, `SMTP_USERNAME`, and `SMTP_PASSWORD` are provided.

## Notes

* Place a real resume file in `public/resume.pdf` or upload it through the Rails Admin site settings.
* Customize social links and site text in the admin panel under Site Settings.
