# SpyFall

A web-based implementation of the popular social deduction game [Spyfall](https://en.wikipedia.org/wiki/Spyfall_(card_game)). Players join shared game rooms using a 5-letter code. One player is secretly assigned as the Spy — everyone else knows the location. The Spy must figure out the location before being voted out.

**Live at [spyfall.dannyoppenheimer.com](https://spyfall.dannyoppenheimer.com)**

---

## Features

- Create or join game rooms with a 5-letter room code
- Supports Spyfall 1 locations, Spyfall 2 locations, and a custom extra pack
- Real-time multiplayer via WebSockets
- Configurable match timer (5–20 minutes)
- Location and player reference sheets in-game

## Tech Stack

| Layer | Technology |
|---|---|
| Backend | Node.js, Express |
| Real-time | Socket.IO v2 |
| Frontend | Vanilla HTML, CSS, JavaScript |
| Backend hosting | Self-hosted (systemd + Caddy) |
| Frontend hosting | GitHub Pages |
| Domain | Cloudflare |

## Architecture

The project uses a split deployment:

- **Frontend** — static files served via GitHub Pages from the `/docs` directory, available at `spyfall.dannyoppenheimer.com`
- **Backend** — Node.js/Socket.IO server self-hosted behind Caddy at `spyfall-api.dannyoppenheimer.com`, handles all game logic and real-time communication. See `deploy/` for the systemd unit, Caddy config and setup script (`sudo bash deploy/setup.sh`).

## Running Locally

**Prerequisites:** Node.js

```bash
git clone https://github.com/DannyOppenheimer/SpyFall.git
cd SpyFall
npm install
npm start
```

The server starts on port 3000 by default. Open `http://localhost:3000` in your browser.

When opened via `localhost`, the frontend connects to the local server automatically. Server settings can be overridden with the `PORT`, `HOST`, `BACKEND_URL` and `FRONTEND_ORIGIN` environment variables.

## Issues & Suggestions

Open an issue in the [Issues tab](https://github.com/DannyOppenheimer/SpyFall/issues).

— Danny
