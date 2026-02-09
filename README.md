# UDP & QUIC RFC Viewer

A Rails web application for browsing the RFCs (Request for Comments) that define the UDP and QUIC transport protocols. Catalogs 24 standards documents spanning 1980–2025 with an Apple-inspired UI.

## Tech Stack

- **Framework:** Rails 8.1.2
- **Ruby:** 4.0.1
- **Database:** SQLite3
- **Frontend:** Hotwire (Turbo + Stimulus), Tailwind CSS v4
- **JS Bundling:** Import maps (no Node.js required)
- **Asset Pipeline:** Propshaft

## Getting Started

```bash
# Install dependencies
bundle install

# Set up the database
bin/rails db:prepare

# Seed the data (2 protocols, 24 RFCs)
bin/rails db:seed

# Start the server with Tailwind watcher
bin/dev

# Or start Rails server only
bin/rails server
```

## Running Tests

```bash
bin/rails test
# 17 tests, 31 assertions
```

## Data

| Protocol | RFCs | Years |
|----------|------|-------|
| **UDP** | 10 RFCs (768, 1122, 3828, 6935, 6936, 8085, 8304, 8899, 9868, 9869) | 1980–2025 |
| **QUIC** | 14 RFCs (8999, 9000, 9001, 9002, 9114, 9204, 9221, 9250, 9287, 9308, 9312, 9368, 9369, 9443) | 2021–2024 |

## Routes

| Path | Description |
|------|-------------|
| `/` | Landing page with protocol cards |
| `/protocols/:slug` | RFC list for a protocol |
| `/protocols/:slug/rfcs/:number` | RFC detail page |

## Design

Apple Human Interface Guidelines inspired UI featuring:

- Frosted-glass sticky navbar with backdrop blur
- SF Pro system font stack with antialiased rendering
- iOS-style list rows with chevron disclosure indicators
- Pill-shaped action buttons and color-coded status badges
- Rounded cards with ultra-subtle borders

## License

RFC documents are public standards published by the [IETF](https://www.ietf.org/).
