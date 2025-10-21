# MD2PNG - Markdown to PNG Converter

A modern web application that converts markdown text to PNG images with side-by-side preview.

## Features

- Real-time markdown editing with syntax highlighting
- WYSIWYG markdown preview
- Side-by-side markdown and PNG comparison
- Mobile-responsive design
- Built with React + TypeScript frontend and Go backend

## Tech Stack

### Frontend
- Vite
- React 18
- TypeScript
- Tailwind CSS
- shadcn/ui
- React-MD-Editor

### Backend
- Go
- Gin framework
- Pandoc (for markdown processing)
- pdftoppm (for image conversion)

## Prerequisites

- Node.js 18+
- pnpm
- Go 1.19+
- Pandoc
- Poppler (includes pdftoppm)
- PM2

### Install dependencies

#### macOS
```bash
# Install pandoc
brew install pandoc

# Install poppler (includes pdftoppm)
brew install poppler

# Install pnpm
npm install -g pnpm

# Install PM2
npm install -g pm2
```

#### Ubuntu/Debian
```bash
# Install pandoc
sudo apt-get install pandoc

# Install poppler (includes pdftoppm)
sudo apt-get install poppler-utils

# Install pnpm
npm install -g pnpm

# Install PM2
npm install -g pm2
```

## Quick Start

1. Clone and setup:
```bash
git clone <repository-url>
cd md2png
pnpm install
cd backend && go mod tidy
```

2. Start services:
```bash
# Using PM2 (recommended)
./scripts/start.sh

# Or start manually
pnpm dev & cd backend && go run main.go
```

3. Open http://localhost:5173

## Project Structure

```
md2png/
├── frontend/          # React frontend
│   ├── src/
│   │   ├── components/
│   │   ├── pages/
│   │   └── ...
│   ├── package.json
│   └── vite.config.ts
├── backend/           # Go backend
│   ├── main.go
│   ├── handlers/
│   └── go.mod
├── scripts/           # Service scripts
│   ├── start.sh
│   ├── stop.sh
│   └── ecosystem.config.js
└── README.md
```

## API Endpoints

- `POST /api/convert` - Convert markdown to PNG
- `GET /api/health` - Health check

## License

MIT