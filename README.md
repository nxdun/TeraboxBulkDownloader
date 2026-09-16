# TbX - Terabox Bulk Download API 🚀

[![Node.js CI](https://github.com/nxdun/TeraboxBulkDownloader/actions/workflows/node.js.build.check.yml/badge.svg)](https://github.com/nxdun/TeraboxBulkDownloader/actions/workflows/node.js.build.check.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Node.js Version](https://img.shields.io/badge/node-%3E%3D18.0.0-brightgreen)](https://nodejs.org)
[![Docker](https://img.shields.io/badge/docker-supported-blue)](https://www.docker.com/)

A self-hosted backend API for downloading files from Terabox. Supports **single downloads**, **bulk downloads**, **ZIP archiving**, and **local FTP transfer** -- all through simple HTTP endpoints.

## Features

- **Single & Bulk Download** -- Download one or many Terabox files via URL
- **Dual API Failover** -- Automatically retries with a backup API on failure
- **ZIP Archiving** -- Archive downloaded files and transfer them in a single ZIP
- **Progress Tracking** -- Real-time download progress via streamed HTTP responses
- **Error Logging** -- Failed downloads are logged with URLs for easy retry
- **Docker Ready** -- Run anywhere with Docker in seconds

## Quick Start

### Prerequisites

- [Node.js](https://nodejs.org/) >= 18.0.0
- A Terabox API endpoint (see [.env.example](.env.example))

### Installation

```bash
# Clone the repo
git clone https://github.com/nxdun/TeraboxBulkDownloader.git
cd TeraboxBulkDownloader

# Install dependencies
npm install

# Set up environment variables
cp .env.example .env
# Edit .env with your API hosts

# Start in development mode (with auto-reload)
npm run dev

# Or start in production mode
npm start
```

### Docker

```bash
# Using docker-compose (recommended)
cp .env.example .env    # Edit with your values
docker compose up -d

# Or build manually
docker build -t tbx .
docker run -p 3000:3000 --env-file .env -v ./downloads:/app/downloads tbx
```

## API Endpoints

| Method | Endpoint | Description | Parameters |
|--------|----------|-------------|------------|
| `GET` | `/` | Download a single file | `url` - Terabox link |
| `GET` | `/multi` | Bulk download multiple files | `url` - Comma-separated Terabox links |
| `GET` | `/u` | Generate download links to `links.txt` | `url` - Single or comma-separated links |
| `GET` | `/ping` | Health check | None |
| `GET` | `/download` | ZIP the downloads folder and send it | None |
| `GET` | `/del` | Delete all created ZIP files | None |
| `GET` | `/deldown` | Delete all downloaded files | None |

### Examples

```bash
# Download a single file
curl "http://localhost:3000/?url=https://terabox.com/s/your-link-here"

# Bulk download multiple files
curl "http://localhost:3000/multi?url=https://terabox.com/s/link1,https://terabox.com/s/link2"

# Check server status
curl http://localhost:3000/ping

# Download all files as ZIP
curl -O http://localhost:3000/download

# Clean up
curl http://localhost:3000/del      # Remove ZIP files
curl http://localhost:3000/deldown  # Remove downloaded files
```

## Environment Variables

| Variable | Description | Required |
|----------|-------------|----------|
| `API1` | Primary Terabox API host (without `https://`) | Yes |
| `API2` | Backup Terabox API host (without `https://`) | Yes |
| `PORT` | Server port (default: `3000`) | No |

## Project Structure

```
TeraboxBulkDownloader/
├── src/
│   ├── server.js              # Express server & route definitions
│   └── utils/
│       ├── fetchData.js       # API data fetching (v1, used by /multi)
│       ├── fetchDatav2.js     # API data fetching (v2, used by /)
│       ├── downloadHere.js    # File download with progress tracking
│       ├── archiveAndSend.js  # ZIP archiving & transfer
│       └── clearZips.js       # ZIP cleanup utility
├── downloads/                 # Downloaded files (gitignored)
├── Dockerfile                 # Container build config
├── docker-compose.yml         # One-command deployment
├── .env.example               # Environment variable template
└── package.json
```

## Roadmap

- [ ] Folder downloading support
- [ ] Database retrieval mechanism with faster flow
- [ ] Full API documentation (OpenAPI/Swagger)
- [ ] Integration tests
- [ ] Web UI dashboard
- [ ] Cookie-based auth (ndus cookie support)
- [ ] CLI mode alongside API mode

## Contributing

Contributions are welcome! Please read [CONTRIBUTING.md](CONTRIBUTING.md) for details on how to get started.

## Changelog

See [CHANGELOG.md](CHANGELOG.md) for a list of changes.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

Made with ☕ by [Nadu_dev](https://github.com/nxdun)
