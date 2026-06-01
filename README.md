# Enterprise Inventory Management System (IMS)

A production-ready, full-stack inventory management platform built with React, Node.js, Express, and MongoDB.

## Features

- **Dashboard** — Real-time metrics, sales trends, stock monitoring, activity feed
- **Product Management** — CRUD, search, filter, bulk import/export, barcode lookup
- **Category, Supplier, Warehouse, Customer** management
- **Inventory Operations** — Stock in/out, transfers, adjustments, transaction history
- **Invoicing** — Create invoices, PDF export, status tracking
- **Reports & Analytics** — Inventory, sales, warehouse, product performance
- **Admin Module** — User management, RBAC, audit logs, system settings
- **Security** — JWT auth, refresh tokens, bcrypt, RBAC, rate limiting, helmet

## Tech Stack

| Layer | Technologies |
|-------|-------------|
| Frontend | React 18, Tailwind CSS, Redux Toolkit, React Router, Axios, Recharts |
| Backend | Node.js, Express.js, Mongoose |
| Database | MongoDB |
| Auth | JWT + Refresh Tokens, bcrypt |
| Docs | Swagger/OpenAPI |

## Quick Start (Windows — easiest)

1. Install **Node.js 18+** and **MongoDB** (service running)
2. Double-click **`START-IMS.bat`** in the project folder
3. Open **http://localhost:5173** and log in: `admin@ims.com` / `Admin@123`

> If VS Code shows `npm.ps1 cannot be loaded`, use the `.bat` file or tasks with **cmd.exe** (included in `.vscode/tasks.json`).

## Quick Start (manual)

### Prerequisites

- Node.js 18+
- MongoDB 6+ (local or Atlas)

### Installation

```bash
# Or use Command Prompt (cmd), not PowerShell, if scripts are blocked
cd backend && npm install
copy .env.example .env

cd ../frontend && npm install
```

### Configure Backend

Edit `backend/.env`:

```env
MONGODB_URI=mongodb://localhost:27017/ims
JWT_SECRET=your-secret-key
JWT_REFRESH_SECRET=your-refresh-secret
CLIENT_URL=http://localhost:5173
```

### Seed Database

```bash
cd backend
npm run seed
```

### Run Development Servers

```bash
# Terminal 1 — Backend
cd backend && npm run dev

# Terminal 2 — Frontend
cd frontend && npm run dev
```

- Frontend: http://localhost:5173
- API: http://localhost:5000/api/v1
- Swagger: http://localhost:5000/api-docs

### Demo Credentials

| Role | Email | Password |
|------|-------|----------|
| Admin | admin@ims.com | Admin@123 |
| Manager | manager@ims.com | Manager@123 |
| Staff | staff@ims.com | Staff@123 |

## Project Structure

```
├── backend/
│   ├── config/          # Database, Swagger
│   ├── controllers/     # Route handlers
│   ├── middleware/      # Auth, RBAC, upload
│   ├── models/          # Mongoose schemas
│   ├── routes/          # API routes
│   ├── seeds/           # Sample data
│   ├── utils/           # PDF, Excel, audit logger
│   └── server.js
├── frontend/
│   └── src/
│       ├── components/  # UI components
│       ├── pages/       # Route pages
│       ├── services/    # Axios API client
│       └── store/       # Redux slices
└── docs/                # ERD, deployment guides
```

## API Documentation

Swagger UI is available at `/api-docs` when the backend is running.

Full endpoint list: [docs/API.md](docs/API.md)

Key endpoints:

- `POST /api/v1/auth/login` — Authentication (validated)
- `GET /api/v1/dashboard` — Dashboard metrics
- `CRUD /api/v1/products` — Product management + Excel/CSV export
- `POST /api/v1/inventory/stock-in` — Stock operations
- `CRUD /api/v1/invoices` — Invoice management + PDF download
- `GET /api/v1/reports/*` — Reports
- `GET /api/v1/notifications` — Alerts (low stock, invoices, system)
- `POST /api/v1/admin/backups/export` — JSON database backup

## Security

- Passwords hashed with bcrypt (12 rounds)
- JWT access tokens (15min) + refresh tokens (7 days)
- Role-based access control (Admin, Manager, Staff)
- Rate limiting (200 req/15min)
- Helmet security headers
- Input validation
- Audit logging for all mutations

## License

MIT
