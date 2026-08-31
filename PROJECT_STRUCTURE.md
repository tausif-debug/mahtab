# Mahtab Project Structure

## Directory Overview

```
mahtab/
├── .github/                    # GitHub configuration
│   └── workflows/              # CI/CD workflows
├── backend/                    # Node.js Express API
│   ├── config/                 # Configuration files
│   │   └── database.js         # Database connection
│   ├── middleware/             # Express middleware
│   │   └── auth.js             # JWT authentication
│   ├── routes/                 # API routes
│   │   ├── auth.js             # Authentication routes
│   │   ├── accounts.js         # Account management
│   │   ├── inventory.js        # Inventory management
│   │   ├── transactions.js     # Invoice/transaction routes
│   │   └── users.js            # User profile routes
│   ├── Dockerfile              # Backend Docker image
│   ├── .env.example            # Environment template
│   ├── .dockerignore           # Docker ignore file
│   ├── package.json            # Dependencies
│   ├── server.js               # Main server file
│   └── healthcheck.sh          # Health check script
├── frontend/                   # React.js Web App
│   ├── public/                 # Static assets
│   ├── src/                    # React source code
│   │   ├── components/         # React components
│   │   │   └── PrivateRoute.jsx # Protected routes
│   │   ├── pages/              # Page components
│   │   │   ├── Login.jsx       # Login page
│   │   │   ├── Register.jsx    # Registration page
│   │   │   └── Dashboard.jsx   # Main dashboard
│   │   ├── App.jsx             # Main app component
│   │   └── index.js            # React entry point
│   ├── Dockerfile              # Frontend Docker image
│   ├── .env.example            # Environment template
│   ├── .dockerignore           # Docker ignore file
│   └── package.json            # Dependencies
├── database/                   # Database schemas
│   ├── schema.sql              # PostgreSQL schema
│   └── init.sh                 # Database init script
├── docs/                       # Documentation
│   ├── SETUP.md                # Setup instructions
│   └── DOCKER.md               # Docker deployment guide
├── docker-compose.yml          # Docker services definition
├── docker-compose.prod.yml     # Production overrides
├── docker-setup.sh             # Linux/Mac setup script
├── docker-setup.bat            # Windows setup script
├── Makefile                    # Make commands
├── .gitignore                  # Git ignore file
├── docker-build.yml            # CI/CD pipeline
├── DOCKER_QUICK_START.md       # Quick reference
├── README.md                   # Project overview
└── .env.docker                 # Docker env template
```

## Key Files

### Backend (`backend/`)
- **server.js**: Express app configuration
- **config/database.js**: PostgreSQL connection
- **middleware/auth.js**: JWT token verification
- **routes/**: API endpoint handlers
  - `auth.js`: Login, register
  - `accounts.js`: Business accounts CRUD
  - `inventory.js`: Products, stock movements
  - `transactions.js`: Invoices
  - `users.js`: User profile

### Frontend (`frontend/`)
- **src/App.jsx**: Main routing setup
- **src/pages/Login.jsx**: Authentication form
- **src/pages/Dashboard.jsx**: Main application UI
- **src/components/PrivateRoute.jsx**: Protected routes

### Database (`database/`)
- **schema.sql**: Complete PostgreSQL schema
  - Users table
  - Accounts (multiple businesses per user)
  - Chart of Accounts
  - Products & Inventory
  - Suppliers & Customers
  - Invoices & Line Items
  - Journal Entries
  - Audit Log

### Configuration
- **docker-compose.yml**: Development setup
- **docker-compose.prod.yml**: Production overrides
- **Makefile**: Common commands
- **.env.docker**: Environment variables template

## Database Schema

### Core Tables

**users**
- User authentication and profiles
- Multiple accounts per user

**accounts**
- Business accounts
- One per user or organization
- Stores NTN, city, province, fiscal year

**chart_of_accounts**
- General ledger accounts
- Asset, Liability, Equity, Revenue, Expense
- Hierarchical structure

**products**
- Inventory items
- Cost and selling prices
- Stock levels and reorder points
- Tax rates

**stock_movements**
- Track all inventory changes
- In, Out, Adjustment types
- Linked to invoices or purchase orders

**suppliers**
- Vendor information
- Contact details
- Payment terms

**customers**
- Client information
- Credit limits
- Contact details

**invoices**
- Sales documents
- Status tracking (Draft, Issued, Paid, Cancelled)
- Invoice items with tax

**journal_entries**
- Accounting entries
- Can be posted or draft
- Debit/credit lines

**audit_log**
- Complete change history
- User, action, timestamp tracking

## Environment Variables

### Backend (.env)
```env
DATABASE_URL=postgresql://user:password@localhost:5432/mahtab
PORT=5000
JWT_SECRET=your_secret
NODE_ENV=development
```

### Frontend (.env)
```env
REACT_APP_API_URL=http://localhost:5000/api
REACT_APP_APP_NAME=Mahtab
```

## Running the Application

### Docker (Recommended)
```bash
make install    # Setup
make dev        # Development mode
make up         # Start
make down       # Stop
```

### Local Development
```bash
# Backend
cd backend
npm install
npm run dev

# Frontend (another terminal)
cd frontend
npm install
npm start
```

## API Endpoints

### Authentication
- `POST /api/auth/register`
- `POST /api/auth/login`

### Accounts
- `GET /api/accounts`
- `POST /api/accounts`
- `GET /api/accounts/:id`

### Inventory
- `GET /api/inventory/products`
- `POST /api/inventory/products`
- `POST /api/inventory/stock-movement`

### Transactions
- `GET /api/transactions/invoices`
- `POST /api/transactions/invoices`

### Users
- `GET /api/users/profile`

## Next Steps

1. Set up Docker
2. Configure environment variables
3. Run `make install`
4. Access at http://localhost:3000
5. Register and login
6. Create business account
7. Start adding products and invoices
