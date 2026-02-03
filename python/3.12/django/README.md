# Python 3.12 Django

Full Django development environment with Django REST Framework and PostgreSQL support.

## What's Included

### Python Packages
- Django (latest)
- Django REST Framework
- django-cors-headers
- django-filter
- django-extensions
- psycopg2-binary (PostgreSQL adapter)
- python-dotenv
- dj-database-url
- whitenoise (static files)
- gunicorn (production server)

### System Tools
- PostgreSQL client

## VS Code Extensions

- Python + Pylance + Debugger
- Ruff (linting/formatting)
- Django (template support)
- Code Spell Checker

## Ports

- **8000**: Django development server

## Usage

### New Project

```bash
django-admin startproject myproject .
python manage.py runserver 0.0.0.0:8000
```

### Existing Project

```bash
pip install -r requirements.txt
python manage.py migrate
python manage.py runserver 0.0.0.0:8000
```

## Database Configuration

For PostgreSQL, add to your `.env`:

```env
DATABASE_URL=postgres://user:password@host:5432/dbname
```

And in `settings.py`:

```python
import dj_database_url
DATABASES = {
    'default': dj_database_url.config(default='sqlite:///db.sqlite3')
}
```

## Multi-Container Setup

For PostgreSQL in development, create a `docker-compose.yml`:

```yaml
services:
  app:
    image: ghcr.io/datamann1013/devcontainer-python:3.12-django
    volumes:
      - .:/workspace
    ports:
      - "8000:8000"
    depends_on:
      - db

  db:
    image: postgres:16
    environment:
      POSTGRES_DB: myapp
      POSTGRES_USER: postgres
      POSTGRES_PASSWORD: postgres
    volumes:
      - postgres_data:/var/lib/postgresql/data

volumes:
  postgres_data:
```
