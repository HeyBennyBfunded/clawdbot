#!/bin/bash

# BFunded Deployment Script
# Usage: ./deploy.sh [vercel|netlify|local]

set -e

echo "🚀 BFunded Deployment Script"
echo "=============================="

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Function to print colored messages
print_info() {
    echo -e "${BLUE}ℹ️  $1${NC}"
}

print_success() {
    echo -e "${GREEN}✅ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

print_error() {
    echo -e "${RED}❌ $1${NC}"
}

# Check if node_modules exists
if [ ! -d "node_modules" ]; then
    print_info "Installing dependencies..."
    npm install
fi

# Build the project
print_info "Building project..."
npm run build

# Check build success
if [ ! -d "dist" ]; then
    print_error "Build failed - dist folder not found"
    exit 1
fi

print_success "Build completed successfully!"

# Deploy based on argument
DEPLOY_TARGET=${1:-vercel}

case $DEPLOY_TARGET in
    vercel)
        print_info "Deploying to Vercel..."
        if ! command -v vercel &> /dev/null; then
            print_warning "Vercel CLI not found. Installing..."
            npm i -g vercel
        fi
        vercel --prod
        ;;
    
    netlify)
        print_info "Deploying to Netlify..."
        if ! command -v netlify &> /dev/null; then
            print_warning "Netlify CLI not found. Installing..."
            npm i -g netlify-cli
        fi
        netlify deploy --prod --dir=dist
        ;;
    
    local)
        print_info "Starting local preview server..."
        npm run preview
        ;;
    
    *)
        print_error "Unknown deployment target: $DEPLOY_TARGET"
        echo "Usage: ./deploy.sh [vercel|netlify|local]"
        exit 1
        ;;
esac

print_success "Deployment complete!"
