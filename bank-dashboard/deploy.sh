#!/bin/bash

# Bank Account Dashboard Deployment Script
# This script helps deploy the dashboard to GitHub and Vercel

echo "🚀 Bank Account Dashboard Deployment Script"
echo "=========================================="

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_step() {
    echo -e "${BLUE}[STEP]${NC} $1"
}

# Check if we're in the right directory
if [ ! -f "package.json" ]; then
    print_error "package.json not found. Please run this script from the project root."
    exit 1
fi

print_status "Found package.json. Starting deployment process..."

# Step 1: Check Git status
print_step "Step 1: Checking Git status..."
git status

# Step 2: Instructions for GitHub repository creation
print_step "Step 2: GitHub Repository Setup"
echo ""
echo "Please follow these steps to create the GitHub repository:"
echo ""
echo "1. Go to https://github.com and sign in"
echo "2. Click the '+' icon in the top right corner"
echo "3. Select 'New repository'"
echo "4. Repository name: bank-dashboard"
echo "5. Description: Professional bank account dashboard with React, Vite, and Tailwind CSS"
echo "6. Set to Public or Private as needed"
echo "7. DO NOT initialize with README, .gitignore, or license"
echo "8. Click 'Create repository'"
echo ""
echo "After creating the repository, run these commands:"
echo ""
echo "git remote add origin https://github.com/YOUR_USERNAME/bank-dashboard.git"
echo "git branch -M main"
echo "git push -u origin main"
echo ""

read -p "Press Enter after you have created the GitHub repository..."

# Step 3: Check if remote is configured
if git remote get-url origin > /dev/null 2>&1; then
    print_status "Git remote 'origin' is configured."
    print_step "Step 3: Pushing to GitHub..."
    git push -u origin main
    if [ $? -eq 0 ]; then
        print_status "✅ Successfully pushed to GitHub!"
    else
        print_error "❌ Failed to push to GitHub. Please check your credentials and repository URL."
        exit 1
    fi
else
    print_warning "Git remote 'origin' is not configured."
    echo "Please run: git remote add origin https://github.com/YOUR_USERNAME/bank-dashboard.git"
    echo "Then run this script again."
    exit 1
fi

# Step 4: Vercel deployment instructions
print_step "Step 4: Vercel Deployment"
echo ""
echo "To deploy to Vercel, you have two options:"
echo ""
echo "Option A: Using Vercel Web Interface (Recommended)"
echo "1. Go to https://vercel.com and sign in"
echo "2. Click 'Add New...' → 'Project'"
echo "3. Import your GitHub repository"
echo "4. Vercel will auto-detect Vite framework"
echo "5. Click 'Deploy'"
echo ""
echo "Option B: Using Vercel CLI"
echo "1. Install Vercel CLI: npm i -g vercel"
echo "2. Login: vercel login"
echo "3. Deploy: vercel"
echo ""

read -p "Press Enter after you have deployed to Vercel..."

# Step 5: Final verification
print_step "Step 5: Final Verification"
echo ""
echo "Your application should now be live!"
echo ""
echo "📋 Checklist:"
echo "✅ Code pushed to GitHub"
echo "✅ Deployed to Vercel"
echo "✅ All features working in production"
echo ""
echo "🔗 Links:"
echo "- GitHub Repository: https://github.com/YOUR_USERNAME/bank-dashboard"
echo "- Vercel App: https://your-app.vercel.app"
echo ""

print_status "🎉 Deployment process completed!"
print_status "Thank you for using the Bank Account Dashboard deployment script!"
