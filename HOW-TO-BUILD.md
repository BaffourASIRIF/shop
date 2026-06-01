# How to Build & Run Your Inventory System

You have **two versions**. Pick one:

---

## Option A — Simple HTML Shop (easiest)

**No Node.js, no MongoDB.** Data saves in your browser.

### Start
1. Double-click: `shop-inventory\OPEN-SHOP.bat`
2. Or open: `shop-inventory\html\index.html` in Chrome/Edge

### Login
| Email | Password |
|-------|----------|
| admin@shop.com | admin123 |

### Features
- Dashboard, products, categories, stock in/out
- **Invoices** with **Print** button
- Reports, admin clear-all-data

---

## Option B — Full Enterprise IMS (React + API)

**Needs Node.js + MongoDB running.**

### Start (Windows)
1. Double-click: `START-IMS.bat` (project root folder)
2. Open: http://localhost:5173

### Login
| Email | Password |
|-------|----------|
| admin@ims.com | Admin@123 |

### Features
- Everything in Option A, plus suppliers, warehouses, PDF invoices, Excel export, API docs
- Swagger: http://localhost:5000/api-docs

### If VS Code says "npm.ps1 cannot be loaded"
Use **Command Prompt** or the `.bat` files — they avoid PowerShell script blocks.

### Manual commands (cmd.exe)
```bat
cd backend
node seeds\seed.js
node server.js

cd ..\frontend
npm run dev
```

---

## Which should you use?

| Goal | Use |
|------|-----|
| Quick demo, no setup | **HTML Shop** (`shop-inventory`) |
| Real business app, multi-user, database | **Full IMS** (`START-IMS.bat`) |

---

## Clear all data (start fresh)

- **HTML:** Admin → type `CLEAR ALL DATA` + password `admin123`
- **Full IMS:** Admin → System Data tab → same phrase + your admin password
