# Bank Account Dashboard - Deployment Guide

## Overview

This guide provides step-by-step instructions for deploying the Bank Account Dashboard to production using GitHub and Vercel.

---

## Prerequisites

### Required Accounts
- [GitHub Account](https://github.com/signup)
- [Vercel Account](https://vercel.com/signup)
- [Node.js](https://nodejs.org/) (v18 or higher) installed locally

### Required Tools
- Git installed and configured
- GitHub CLI (optional but recommended)
- Vercel CLI (optional but recommended)

---

## Phase 1: GitHub Repository Setup

### 1.1 Initialize Git Repository

```bash
# Navigate to project directory
cd /Users/reshurajrivansh/genai-training/CrewAi/MyBank/bank-dashboard

# Initialize Git repository
git init

# Add all files to staging
git add .

# Create initial commit
git commit -m "feat: Initial commit - Bank Account Dashboard v1.0.0

- Complete React + Vite setup with Tailwind CSS v3
- Implement StatusCard component for account statistics
- Implement AccountList component with filtering capabilities
- Implement MetricsChart component with Recharts
- Create responsive banking dashboard UI
- Add comprehensive documentation"
```

### 1.2 Create GitHub Repository

#### Option A: Using GitHub Web Interface
1. Go to [GitHub](https://github.com) and sign in
2. Click the "+" icon in the top right corner
3. Select "New repository"
4. Repository name: `bank-dashboard`
5. Description: `Professional bank account dashboard with React, Vite, and Tailwind CSS`
6. Set to Public or Private based on requirements
7. Do NOT initialize with README (we already have one)
8. Click "Create repository"

#### Option B: Using GitHub CLI
```bash
# Create repository on GitHub
gh repo create bank-dashboard --public --description "Professional bank account dashboard with React, Vite, and Tailwind CSS"

# Add remote and push
git remote add origin https://github.com/YOUR_USERNAME/bank-dashboard.git
git branch -M main
git push -u origin main
```

### 1.3 Configure Repository Settings

#### Add .gitignore (if not present)
```bash
# Create comprehensive .gitignore
cat > .gitignore << 'EOF'
# Dependencies
node_modules/
npm-debug.log*
yarn-debug.log*
yarn-error.log*

# Production builds
dist/
build/

# Environment variables
.env
.env.local
.env.development.local
.env.test.local
.env.production.local

# IDE and editor files
.vscode/
.idea/
*.swp
*.swo
*~

# OS generated files
.DS_Store
.DS_Store?
._*
.Spotlight-V100
.Trashes
ehthumbs.db
Thumbs.db

# Logs
logs
*.log

# Runtime data
pids
*.pid
*.seed
*.pid.lock

# Coverage directory used by tools like istanbul
coverage/

# Dependency directories
jspm_packages/

# Optional npm cache directory
.npm

# Optional eslint cache
.eslintcache

# Output of 'npm pack'
*.tgz

# Yarn Integrity file
.yarn-integrity

# parcel-bundler cache (https://parceljs.org/)
.cache
.parcel-cache

# next.js build output
.next

# nuxt.js build output
.nuxt

# vuepress build output
.vuepress/dist

# Serverless directories
.serverless

# FuseBox cache
.fusebox/

# DynamoDB Local files
.dynamodb/

# TernJS port file
.tern-port
EOF
```

#### Create README.md
```bash
cat > README.md << 'EOF'
# Bank Account Dashboard

A professional bank account dashboard built with React, Vite, and Tailwind CSS.

## Features

- 📊 Real-time account statistics
- 📋 Filterable account management table
- 📈 Interactive data visualization with Recharts
- 📱 Fully responsive design
- 🎨 Professional banking UI/UX
- ⚡ Fast performance with Vite

## Tech Stack

- **Frontend:** React 19
- **Build Tool:** Vite
- **Styling:** Tailwind CSS v3
- **Charts:** Recharts
- **Deployment:** Vercel

## Getting Started

### Prerequisites

- Node.js 18+ 
- npm or yarn

### Installation

\`\`\`bash
# Clone the repository
git clone https://github.com/YOUR_USERNAME/bank-dashboard.git
cd bank-dashboard

# Install dependencies
npm install

# Start development server
npm run dev
\`\`\`

### Development

\`\`\`bash
# Start development server
npm run dev

# Build for production
npm run build

# Preview production build
npm run preview

# Run linter
npm run lint
\`\`\`

## Project Structure

\`\`\`
bank-dashboard/
├── src/
│   ├── components/
│   │   ├── Dashboard.jsx
│   │   ├── AccountList.jsx
│   │   ├── MetricsChart.jsx
│   │   └── StatusCard.jsx
│   ├── data/
│   │   ├── accounts.json
│   │   └── metrics.json
│   ├── App.jsx
│   ├── main.jsx
│   └── index.css
├── docs/
│   ├── PRD.md
│   └── DEPLOYMENT.md
├── public/
├── tailwind.config.js
├── postcss.config.js
├── vite.config.js
└── package.json
\`\`\`

## Deployment

This application is deployed on Vercel and automatically updates when changes are pushed to the main branch.

[View Live Application](https://your-app.vercel.app)

## Contributing

1. Fork the repository
2. Create a feature branch (\`git checkout -b feature/amazing-feature\`)
3. Commit your changes (\`git commit -m 'Add some amazing feature'\`)
4. Push to the branch (\`git push origin feature/amazing-feature\`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the LICENSE file for details.
EOF
```

---

## Phase 2: Vercel Deployment

### 2.1 Connect Vercel to GitHub

#### Option A: Using Vercel Web Interface
1. Sign in to [Vercel Dashboard](https://vercel.com/dashboard)
2. Click "Add New..." → "Project"
3. Import the GitHub repository
4. Vercel will automatically detect the framework (Vite)
5. Configure build settings:
   - **Framework Preset:** Vite
   - **Root Directory:** ./
   - **Build Command:** `npm run build`
   - **Output Directory:** `dist`
   - **Install Command:** `npm install`
6. Click "Deploy"

#### Option B: Using Vercel CLI
```bash
# Install Vercel CLI
npm i -g vercel

# Login to Vercel
vercel login

# Deploy from project directory
cd /Users/reshurajrivansh/genai-training/CrewAi/MyBank/bank-dashboard
vercel

# Follow the prompts to link to your Vercel account and GitHub repository
```

### 2.2 Configure Environment Variables

Currently, the application doesn't require environment variables, but for future enhancements:

```bash
# Example environment variables for future use
vercel env add API_URL
vercel env add NODE_ENV
```

### 2.3 Set Up Custom Domain (Optional)

1. In Vercel Dashboard, go to Project Settings
2. Click "Domains"
3. Add your custom domain
4. Configure DNS records as instructed by Vercel

---

## Phase 3: CI/CD Pipeline Setup

### 3.1 GitHub Actions Workflow

Create `.github/workflows/ci.yml`:

```bash
mkdir -p .github/workflows
cat > .github/workflows/ci.yml << 'EOF'
name: CI/CD Pipeline

on:
  push:
    branches: [ main ]
  pull_request:
    branches: [ main ]

jobs:
  test:
    runs-on: ubuntu-latest
    
    strategy:
      matrix:
        node-version: [18.x, 20.x]
    
    steps:
    - uses: actions/checkout@v4
    
    - name: Use Node.js ${{ matrix.node-version }}
      uses: actions/setup-node@v4
      with:
        node-version: ${{ matrix.node-version }}
        cache: 'npm'
    
    - name: Install dependencies
      run: npm ci
    
    - name: Run linter
      run: npm run lint
    
    - name: Build application
      run: npm run build
    
    - name: Upload build artifacts
      uses: actions/upload-artifact@v4
      with:
        name: build-files
        path: dist/
        retention-days: 1

  deploy:
    needs: test
    runs-on: ubuntu-latest
    if: github.ref == 'refs/heads/main'
    
    steps:
    - name: Deploy to Vercel
      uses: amondnet/vercel-action@v25
      with:
        vercel-token: ${{ secrets.VERCEL_TOKEN }}
        vercel-org-id: ${{ secrets.ORG_ID }}
        vercel-project-id: ${{ secrets.PROJECT_ID }}
        vercel-args: '--prod'
EOF
```

### 3.2 Configure Vercel Secrets

1. Get your Vercel token: Vercel Dashboard → Settings → Tokens
2. Get Organization ID and Project ID from Vercel
3. Add to GitHub repository secrets:
   - `VERCEL_TOKEN`
   - `ORG_ID`
   - `PROJECT_ID`

---

## Phase 4: Production Optimization

### 4.1 Performance Optimization

Add to `vite.config.js`:

```javascript
import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'

export default defineConfig({
  plugins: [react()],
  build: {
    rollupOptions: {
      output: {
        manualChunks: {
          vendor: ['react', 'react-dom'],
          charts: ['recharts']
        }
      }
    },
    minify: 'terser',
    sourcemap: true,
    chunkSizeWarningLimit: 1000
  },
  server: {
    port: 5173,
    open: true
  }
})
```

### 4.2 Add Meta Tags and SEO

Update `index.html`:

```html
<!doctype html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <link rel="icon" type="image/svg+xml" href="/vite.svg" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta name="description" content="Professional bank account dashboard with real-time analytics and account management features." />
    <meta name="keywords" content="bank dashboard, account management, financial analytics, react, vercel" />
    <meta name="author" content="Your Name" />
    
    <!-- Open Graph / Facebook -->
    <meta property="og:type" content="website" />
    <meta property="og:url" content="https://your-app.vercel.app/" />
    <meta property="og:title" content="Bank Account Dashboard" />
    <meta property="og:description" content="Professional bank account dashboard with real-time analytics and account management features." />
    <meta property="og:image" content="/og-image.png" />

    <!-- Twitter -->
    <meta property="twitter:card" content="summary_large_image" />
    <meta property="twitter:url" content="https://your-app.vercel.app/" />
    <meta property="twitter:title" content="Bank Account Dashboard" />
    <meta property="twitter:description" content="Professional bank account dashboard with real-time analytics and account management features." />
    <meta property="twitter:image" content="/og-image.png" />
    
    <title>Bank Account Dashboard</title>
  </head>
  <body>
    <div id="root"></div>
    <script type="module" src="/src/main.jsx"></script>
  </body>
</html>
```

---

## Phase 5: Monitoring and Maintenance

### 5.1 Vercel Analytics

1. Enable Vercel Analytics in project settings
2. Monitor performance metrics
3. Track user engagement

### 5.2 Error Monitoring

Consider adding error monitoring:
- Sentry for error tracking
- LogRocket for session replay

### 5.3 Performance Monitoring

Regular checks:
- Google PageSpeed Insights
- Lighthouse audits
- Core Web Vitals monitoring

---

## Deployment Checklist

### Pre-Deployment Checklist
- [ ] All features tested locally
- [ ] No console errors or warnings
- [ ] Responsive design verified
- [ ] Performance optimized
- [ ] Security review completed
- [ ] Documentation updated

### Post-Deployment Checklist
- [ ] Application loads correctly
- [ ] All features work in production
- [ ] SSL certificate active
- [ ] Domain properly configured
- [ ] Analytics tracking enabled
- [ ] Error monitoring active

---

## Troubleshooting

### Common Issues

#### Build Failures
```bash
# Clear node_modules and reinstall
rm -rf node_modules package-lock.json
npm install

# Check for TypeScript errors
npm run build
```

#### Deployment Issues
- Check Vercel build logs
- Verify environment variables
- Ensure all dependencies are listed in package.json

#### Performance Issues
- Run Lighthouse audit
- Check bundle size with Vite Bundle Analyzer
- Optimize images and assets

---

## Support

For deployment issues:
- [Vercel Documentation](https://vercel.com/docs)
- [GitHub Actions Documentation](https://docs.github.com/en/actions)
- [Vite Documentation](https://vitejs.dev/)

---

*This deployment guide is maintained alongside the project. Please update it as deployment processes evolve.*
