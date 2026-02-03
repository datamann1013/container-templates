# Python 3.12 FastAPI

FastAPI development environment with async support and SQLAlchemy.

## What's Included

### Python Packages
- FastAPI
- Uvicorn (ASGI server with standard extras)
- SQLAlchemy (ORM)
- Alembic (migrations)
- psycopg2-binary & asyncpg (PostgreSQL)
- Pydantic & pydantic-settings
- python-dotenv
- python-multipart (form data)
- httpx (async HTTP client)
- pytest & pytest-asyncio

## Ports

- **8000**: Uvicorn server

## Usage

### Quick Start

Create `main.py`:

```python
from fastapi import FastAPI

app = FastAPI()

@app.get("/")
async def root():
    return {"message": "Hello World"}
```

Run the server:

```bash
uvicorn main:app --host 0.0.0.0 --reload
```

### With SQLAlchemy

```python
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker, declarative_base

DATABASE_URL = "postgresql://user:pass@localhost/db"
engine = create_engine(DATABASE_URL)
SessionLocal = sessionmaker(bind=engine)
Base = declarative_base()
```

### Running Tests

```bash
pytest
```

## API Documentation

FastAPI automatically generates docs:
- Swagger UI: http://localhost:8000/docs
- ReDoc: http://localhost:8000/redoc
