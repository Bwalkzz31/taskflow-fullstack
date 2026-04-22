-- Run this file once to set up your database schema
-- psql -U postgres -d taskmanager -f schema.sql

-- UUID extension: lets PostgreSQL generate unique IDs like "550e8400-e29b-41d4..."
-- UUIDs are better than sequential IDs (1, 2, 3...) because you can't guess
-- other users' resource IDs by just incrementing a number.
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- ── Users ──────────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS users (
  id            UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  name          VARCHAR(100) NOT NULL,
  email         VARCHAR(255) UNIQUE NOT NULL,
  password_hash TEXT NOT NULL,
  created_at    TIMESTAMPTZ DEFAULT NOW(),
  updated_at    TIMESTAMPTZ DEFAULT NOW()
);

-- Index on email because we query by it on every login
-- An index is like a book's index: instead of reading every page (full table scan),
-- the DB jumps straight to the right row.
CREATE INDEX IF NOT EXISTS idx_users_email ON users(email);

-- ── Tasks ──────────────────────────────────────────────────────────────────
CREATE TYPE task_status   AS ENUM ('todo', 'in_progress', 'completed');
CREATE TYPE task_priority AS ENUM ('low', 'medium', 'high');

CREATE TABLE IF NOT EXISTS tasks (
  id          UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id     UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  title       VARCHAR(255) NOT NULL,
  description TEXT,
  status      task_status   DEFAULT 'todo',
  priority    task_priority DEFAULT 'medium',
  due_date    DATE,
  created_at  TIMESTAMPTZ DEFAULT NOW(),
  updated_at  TIMESTAMPTZ DEFAULT NOW()
);

-- Index on user_id: every query filters by this, so it must be fast
CREATE INDEX IF NOT EXISTS idx_tasks_user_id ON tasks(user_id);
CREATE INDEX IF NOT EXISTS idx_tasks_status  ON tasks(user_id, status);
