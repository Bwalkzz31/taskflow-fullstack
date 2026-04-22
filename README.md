# ✓ TaskFlow — Full-Stack Task Manager

A full-stack task management application built with **React**, **TypeScript**, **Node.js**, **Express**, and **PostgreSQL**. Features JWT authentication, RESTful API design, and a responsive UI.

> Built as a portfolio project to demonstrate full-stack TypeScript development.

---

## Features

- **Authentication** — Secure register/login with bcrypt password hashing and JWT tokens
- **Task CRUD** — Create, read, update, and delete tasks
- **Status Workflow** — Move tasks through `To Do → In Progress → Completed`
- **Priority Levels** — Low, Medium, High with visual indicators
- **Due Dates** — Set and display deadlines
- **Filter by Status** — View tasks by their current state
- **Persistent Sessions** — Stay logged in across page refreshes
- **Protected Routes** — Unauthenticated users are redirected to login

---

## Tech Stack

| Layer | Technology |
|---|---|
| Frontend | React 18, TypeScript, Vite, React Router |
| Backend | Node.js, Express, TypeScript |
| Database | PostgreSQL |
| Auth | JSON Web Tokens (JWT), bcryptjs |
| HTTP Client | Axios |

---

## Project Structure

```
task-manager/
├── backend/
│   ├── src/
│   │   ├── controllers/     # Business logic (auth, tasks)
│   │   ├── middleware/      # JWT authentication guard
│   │   ├── routes/          # API route definitions
│   │   ├── db.ts            # PostgreSQL connection pool
│   │   └── index.ts         # Express server entry point
│   ├── schema.sql           # Database schema
│   └── tsconfig.json
└── frontend/
    ├── src/
    │   ├── api/             # Axios client with auth interceptor
    │   ├── components/      # Reusable components (ProtectedRoute)
    │   ├── context/         # React Context for global auth state
    │   ├── hooks/           # Custom hooks (useTasks)
    │   ├── pages/           # Login, Register, Dashboard
    │   ├── types/           # Shared TypeScript interfaces
    │   └── main.tsx         # App entry point
    └── vite.config.ts
```

---

## Getting Started

### Prerequisites

- Node.js 18+
- PostgreSQL 14+

### 1. Clone the repository

```bash
git clone https://github.com/YOUR_USERNAME/task-manager.git
cd task-manager
```

### 2. Set up the database

```bash
# Create the database
createdb taskmanager

# Run the schema
psql -U postgres -d taskmanager -f backend/schema.sql
```

### 3. Configure environment variables

```bash
cd backend
cp .env.example .env
# Edit .env with your database credentials and a JWT secret
```

### 4. Install dependencies and run

```bash
# From the root directory
npm run install:all

# Start both servers (frontend + backend) concurrently
npm run dev
```

The app will be available at **http://localhost:5173**

---

## API Endpoints

| Method | Endpoint | Auth | Description |
|---|---|---|---|
| POST | `/api/auth/register` | ❌ | Create a new account |
| POST | `/api/auth/login` | ❌ | Login and receive a JWT |
| GET | `/api/tasks` | ✅ | Get all tasks (supports `?status=` filter) |
| POST | `/api/tasks` | ✅ | Create a new task |
| PATCH | `/api/tasks/:id` | ✅ | Update a task |
| DELETE | `/api/tasks/:id` | ✅ | Delete a task |

---

## Key Design Decisions

**JWT over sessions** — JWTs are stateless; the server doesn't need to store session data. Scales horizontally without a shared session store.

**UUID primary keys** — Avoids sequential ID enumeration attacks (you can't guess other users' task IDs by incrementing a number).

**Parameterised SQL queries** — All database queries use `$1, $2` placeholders rather than string interpolation, preventing SQL injection.

**Connection pooling** — The PostgreSQL pool reuses existing connections rather than opening a new one per request, dramatically improving performance under load.

---

## Possible Extensions

- [ ] Drag-and-drop task reordering
- [ ] Task categories / tags
- [ ] Email reminders for due dates
- [ ] Team collaboration (shared task boards)
- [ ] Unit and integration tests (Jest, Supertest)
- [ ] Docker Compose for one-command setup
- [ ] Deploy to Railway / Render / Vercel

---

## License

MIT
