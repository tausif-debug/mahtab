# Vercel Deployment Guide

## Overview

Vercel is ideal for hosting the **React frontend**, but the **Node.js backend** requires a different approach since Vercel's serverless functions have limitations.

## Strategy

### Option 1: Frontend on Vercel + Backend on Alternative Platform (Recommended)

**Frontend (Vercel)** → **Backend (Railway/Render)** → **Database (Supabase/Railway)**

### Option 2: Frontend on Vercel + Backend as Vercel Serverless Functions

Possible but has limitations (cold starts, no persistent connections)

---

## Option 1: Frontend on Vercel + Separate Backend

### Step 1: Deploy Frontend to Vercel

#### 1.1 Create Vercel Account
- Go to [vercel.com](https://vercel.com)
- Sign up with GitHub
- Create a new project

#### 1.2 Import Repository
```
Select Repository → tausif-debug/mahtab
```

#### 1.3 Configure Project
- **Framework Preset**: Create React App
- **Root Directory**: `frontend`
- **Environment Variables**:
  ```
  REACT_APP_API_URL=https://your-backend-domain.com/api
  REACT_APP_APP_NAME=Mahtab
  ```

#### 1.4 Deploy
Click "Deploy" - Vercel will automatically build and deploy

**Frontend URL**: `https://your-project.vercel.app`

---

### Step 2: Deploy Backend to Railway or Render

#### Using Railway (Recommended for Beginners)

##### 2.1 Create Railway Account
- Go to [railway.app](https://railway.app)
- Sign up with GitHub

##### 2.2 Create New Project
```
New Project → Deploy from GitHub repo
```

##### 2.3 Select Repository
- Choose `tausif-debug/mahtab`
- Select root directory: `backend`

##### 2.4 Add PostgreSQL Database
```
Add → Database → PostgreSQL
```

##### 2.5 Configure Environment Variables
```
DATABASE_URL=postgresql://user:password@host:5432/mahtab
DB_HOST=postgres-host
DB_PORT=5432
DB_NAME=mahtab
DB_USER=postgres
DB_PASSWORD=your-secure-password
PORT=8080
NODE_ENV=production
JWT_SECRET=generate-a-secure-random-key-here
```

##### 2.6 Deploy
Railway will build and deploy automatically

**Backend URL**: `https://your-backend-domain.railway.app`

---

### Step 3: Update Frontend with Backend URL

In Vercel dashboard:
1. Go to Settings → Environment Variables
2. Update `REACT_APP_API_URL`:
   ```
   REACT_APP_API_URL=https://your-backend-domain.railway.app/api
   ```
3. Redeploy project

---

## Option 2: Everything on Vercel (With Serverless Backend)

### Create Vercel API Routes

#### Create `api/auth/login.js`

```javascript
import pool from '../../backend/config/database';
import bcrypt from 'bcrypt';
import jwt from 'jsonwebtoken';

export default async (req, res) => {
  if (req.method !== 'POST') {
    return res.status(405).json({ error: 'Method not allowed' });
  }

  const { username, password } = req.body;

  try {
    const result = await pool.query(
      'SELECT * FROM users WHERE username = $1',
      [username]
    );

    if (result.rows.length === 0) {
      return res.status(401).json({ error: 'Invalid credentials' });
    }

    const user = result.rows[0];
    const passwordMatch = await bcrypt.compare(password, user.password_hash);

    if (!passwordMatch) {
      return res.status(401).json({ error: 'Invalid credentials' });
    }

    const token = jwt.sign(
      { userId: user.id, username: user.username },
      process.env.JWT_SECRET,
      { expiresIn: '7d' }
    );

    res.json({
      message: 'Login successful',
      token,
      user: {
        id: user.id,
        username: user.username,
        email: user.email,
        full_name: user.full_name
      }
    });
  } catch (error) {
    res.status(500).json({ error: 'Server error' });
  }
};
```

#### `vercel.json`

```json
{
  "buildCommand": "cd frontend && npm run build",
  "outputDirectory": "frontend/build",
  "env": {
    "DATABASE_URL": "@database_url",
    "JWT_SECRET": "@jwt_secret"
  },
  "functions": {
    "api/**/*.js": {
      "memory": 1024,
      "maxDuration": 30
    }
  }
}
```

**Limitations:**
- ❌ 30 second timeout
- ❌ No WebSocket support
- ❌ Cold starts (slow first request)
- ✅ Cost-effective for low traffic

---

## Recommended Setup for Production

### Architecture

```
┌─────────────────┐
│  React Frontend │
│ (Vercel CDN)    │
└────────┬────────┘
         │
         ▼
┌─────────────────────────────┐
│   Backend API (Railway)     │
│  - Node.js Express          │
│  - Persistent server        │
│  - Full database access     │
└────────┬────────────────────┘
         │
         ▼
┌─────────────────────────────┐
│  PostgreSQL Database        │
│  (Railway or Supabase)      │
└─────────────────────────────┘
```

### Deployment Steps

1. **Push to GitHub**
   ```bash
   git add .
   git commit -m "Ready for deployment"
   git push origin main
   ```

2. **Deploy Frontend (Vercel)**
   - Connect GitHub repo
   - Root: `frontend`
   - Build: `npm run build`
   - Environment: `REACT_APP_API_URL`

3. **Deploy Backend (Railway)**
   - Connect GitHub repo
   - Root: `backend`
   - Add PostgreSQL plugin
   - Environment variables (auto-configured)

4. **Update API URL**
   - Get backend URL from Railway
   - Update frontend environment in Vercel
   - Redeploy

---

## Testing Deployment

### Frontend Test
```bash
curl https://your-project.vercel.app
# Should return React app
```

### Backend Test
```bash
curl https://your-backend.railway.app/api/health
# Should return: { "status": "OK" }
```

### Full Integration Test
1. Open frontend: `https://your-project.vercel.app`
2. Register new account
3. Login
4. Create business account
5. Add products

---

## Cost Breakdown

| Service | Free Tier | Paid |
|---------|-----------|------|
| **Vercel** | 10GB bandwidth | $20+/month |
| **Railway** | $5 credits/month | Pay-as-you-go (~$5-20/month) |
| **Supabase** | 500MB database | $25+/month |

**Total Cost**: $0 - $25/month (free tier)

---

## Troubleshooting

### Frontend Can't Reach Backend
```javascript
// Check browser console
const apiUrl = process.env.REACT_APP_API_URL;
console.log('API URL:', apiUrl);

// Test endpoint
fetch(apiUrl + '/health')
  .then(r => r.json())
  .then(d => console.log('Backend OK:', d))
  .catch(e => console.error('Backend error:', e));
```

### CORS Errors
Backend needs CORS enabled:
```javascript
const cors = require('cors');
app.use(cors({
  origin: 'https://your-project.vercel.app',
  credentials: true
}));
```

### Database Connection Fails
1. Check Railway database credentials
2. Verify DATABASE_URL is correct
3. Check firewall/IP whitelist

---

## Next Steps

- [ ] Create Vercel account and deploy frontend
- [ ] Create Railway account and deploy backend
- [ ] Set up environment variables
- [ ] Test full integration
- [ ] Monitor logs and performance
- [ ] Set up automatic deployments (GitHub Actions)

