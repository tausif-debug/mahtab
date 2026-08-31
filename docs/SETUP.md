# Mahtab Setup Guide

## Prerequisites

- Node.js v16 or higher
- PostgreSQL 12 or higher
- npm or yarn package manager
- Git

## Backend Setup

### 1. Database Setup

```bash
# Create database
createdb mahtab

# Or using PostgreSQL CLI
psql
# Then run: CREATE DATABASE mahtab;
```

### 2. Run Schema

```bash
cd database
psql -U postgres -d mahtab -f schema.sql
```

### 3. Backend Installation

```bash
cd backend

# Install dependencies
npm install

# Create .env file
cp .env.example .env

# Update .env with your database credentials
# DATABASE_URL=postgresql://username:password@localhost:5432/mahtab
# JWT_SECRET=your_secret_key_here
```

### 4. Start Backend Server

```bash
npm run dev
```

Server will run on `http://localhost:5000`

## Frontend Setup

### 1. Installation

```bash
cd frontend

# Install dependencies
npm install

# Create .env file
cp .env.example .env
```

### 2. Start Frontend

```bash
npm start
```

Application will open on `http://localhost:3000`

## First Time Usage

1. **Register Account**
   - Go to http://localhost:3000/register
   - Create a new account with username, email, and password

2. **Login**
   - Navigate to http://localhost:3000/login
   - Use your credentials

3. **Create Business Account**
   - Click "New Account"
   - Enter business details (name, type, city, province, NTN)

4. **Add Products**
   - Go to Inventory section
   - Add products with pricing and stock levels

5. **Create Invoices**
   - Create customers
   - Generate invoices with line items
   - Track payments

## API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user

### Accounts
- `GET /api/accounts` - Get user accounts
- `POST /api/accounts` - Create new account
- `GET /api/accounts/:id` - Get account details

### Inventory
- `GET /api/inventory/products` - Get products
- `POST /api/inventory/products` - Add product
- `GET /api/inventory/products/low-stock` - Get low stock items
- `POST /api/inventory/stock-movement` - Update stock

### Transactions
- `GET /api/transactions/invoices` - Get invoices
- `POST /api/transactions/invoices` - Create invoice

## Environment Variables

### Backend (.env)
```
DATABASE_URL=postgresql://user:password@localhost:5432/mahtab
PORT=5000
JWT_SECRET=your_secret_key
```

### Frontend (.env)
```
REACT_APP_API_URL=http://localhost:5000/api
REACT_APP_APP_NAME=Mahtab
```

## Troubleshooting

### Database Connection Error
- Ensure PostgreSQL is running
- Check credentials in .env
- Verify database exists

### Port Already in Use
- Backend: Change PORT in .env
- Frontend: Set PORT environment variable

### CORS Errors
- Ensure backend CORS is configured correctly
- Check API_URL in frontend .env

## Next Steps

- Add customer management
- Implement payment tracking
- Add financial reporting
- Set up SMS notifications
- Add multi-user support with roles
