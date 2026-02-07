# BFunded - Fundraising Management Platform

A dual-mode fundraising management platform for founders and agencies.

![BFunded Screenshot](./screenshot.png)

## Features

### Founder Mode
- **Home Dashboard**: Raise progress tracker, action items, activity feed
- **Activity Feed**: Filter by type, search functionality
- **Investor Network**: 
  - List view with Priority Next, Warm, Possible, Suggested investors
  - **Interactive Network Map**: D3-powered visualization with draggable nodes
- **Advanced**: Asset upload, update composer, settings

### Agency Mode
- **Attention View**: Needs Action, At Risk, Healthy campaigns
- **Campaigns**: Sortable table with detailed campaign view
- **System**: Agent health, throughput metrics, system status
- **Analytics Dashboard**: Charts and KPIs with Recharts

## Tech Stack

- **Framework**: React + TypeScript + Vite
- **Styling**: Tailwind CSS
- **UI Components**: shadcn/ui
- **Charts**: Recharts
- **Network Visualization**: D3.js
- **Deployment**: Vercel

## Quick Start

```bash
# Install dependencies
npm install

# Start development server
npm run dev

# Build for production
npm run build

# Preview production build
npm run preview
```

## Deployment

### Option 1: Vercel (Recommended)

1. **Install Vercel CLI**
   ```bash
   npm i -g vercel
   ```

2. **Login to Vercel**
   ```bash
   vercel login
   ```

3. **Deploy**
   ```bash
   vercel --prod
   ```

### Option 2: GitHub + Vercel (Auto-deploy)

1. Push code to GitHub
2. Connect repository to Vercel
3. Configure environment variables:
   - `VERCEL_TOKEN`
   - `VERCEL_ORG_ID`
   - `VERCEL_PROJECT_ID`
4. Every push to `main` branch will auto-deploy

### Option 3: Netlify

1. Install Netlify CLI
   ```bash
   npm i -g netlify-cli
   ```

2. Deploy
   ```bash
   netlify deploy --prod --dir=dist
   ```

## Project Structure

```
app/
├── src/
│   ├── components/ui/     # shadcn/ui components
│   ├── hooks/             # Custom hooks (useAppState)
│   ├── sections/          # Page sections
│   │   ├── founder/       # Founder mode views
│   │   └── agency/        # Agency mode views
│   ├── types/             # TypeScript types
│   ├── App.tsx            # Main app component
│   └── main.tsx           # Entry point
├── public/                # Static assets
├── .github/workflows/     # CI/CD configuration
├── vercel.json            # Vercel configuration
└── package.json
```

## Updating the App

### Method 1: Vercel Dashboard
1. Go to [vercel.com](https://vercel.com)
2. Select your project
3. Go to "Git" tab
4. Connect your GitHub repository
5. Push changes to deploy automatically

### Method 2: Vercel CLI
```bash
# Make your changes
# Then deploy
vercel --prod
```

### Method 3: GitHub Actions
1. Fork/clone this repository
2. Add secrets to GitHub:
   - `VERCEL_TOKEN` - Get from [vercel.com/account/tokens](https://vercel.com/account/tokens)
   - `VERCEL_ORG_ID` - From project settings
   - `VERCEL_PROJECT_ID` - From project settings
3. Push to `main` branch to auto-deploy

## Environment Variables

Create `.env.local` for local development:

```env
VITE_APP_NAME=BFunded
```

## License

MIT
