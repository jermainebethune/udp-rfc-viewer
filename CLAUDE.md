# UDP & QUIC RFC Viewer

## Project Overview
A Rails 8.1 web application for browsing the RFCs (Request for Comments) that define the UDP and QUIC transport protocols. The app catalogs 24 standards documents spanning 1980-2025 with a clean, responsive Tailwind CSS interface.

## Tech Stack
- **Framework:** Rails 8.1.2
- **Ruby:** 4.0.1 (via RVM, compiled with `--with-openssl-dir=/opt/homebrew/opt/openssl@3`)
- **Database:** SQLite3
- **Frontend:** Hotwire (Turbo + Stimulus), Tailwind CSS v4
- **JS Bundling:** Import maps (no Node.js required)
- **Asset Pipeline:** Propshaft

## Development Commands
```bash
# Start the server (with Tailwind watcher)
bin/dev

# Start Rails server only
bin/rails server

# Run tests
bin/rails test

# Seed/reseed the database
bin/rails db:seed

# Full RVM setup (if needed)
source ~/.rvm/scripts/rvm && rvm use ruby-4.0.1
```

## Architecture

### Models
- **Protocol** (`protocols` table) — has_many :rfcs. Uses `slug` for friendly URLs (`/protocols/udp`).
- **Rfc** (`rfcs` table) — belongs_to :protocol. Keyed by `number` in URLs (`/protocols/udp/rfcs/768`). Computed `ietf_url` and `datatracker_url` methods.

### Routes
```
GET /                              → protocols#index (landing page)
GET /protocols/:slug               → protocols#show  (RFC list)
GET /protocols/:slug/rfcs/:number  → rfcs#show       (RFC detail)
```

### Data
- **10 UDP RFCs:** 768, 1122, 3828, 6935, 6936, 8085, 8304, 8899, 9868, 9869
- **14 QUIC RFCs:** 8999, 9000, 9001, 9002, 9114, 9204, 9221, 9250, 9287, 9308, 9312, 9368, 9369, 9443
- All data is seeded via `db/seeds.rb` (idempotent)

### Views
- Landing page with protocol cards (grid layout)
- Protocol show page with responsive RFC table (status badges color-coded)
- RFC detail page with metadata, description, and external links to RFC Editor / IETF Datatracker
- Shared `_status_badge` partial

## Current Progress
- [x] Environment setup (Ruby 4.0.1, gems, database)
- [x] Database schema (protocols + rfcs tables with indices)
- [x] Models with validations, associations, scopes
- [x] Routes with nested resources and friendly slugs
- [x] Controllers (ProtocolsController, RfcsController)
- [x] Views with Tailwind CSS (landing page, protocol list, RFC detail)
- [x] Seed data (2 protocols, 24 RFCs with descriptions)
- [x] Test suite (17 tests, all passing)

## Potential Next Steps
- Search/filter functionality for RFCs (Stimulus controller)
- PDF viewer integration for reading RFCs inline
- Additional protocols (TCP, TLS, HTTP/2, etc.)
- Dark mode toggle
- Comparison view between related RFCs
- API endpoint (JSON) for RFC data
- Initial git commit
