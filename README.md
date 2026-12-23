# QMSWall — Quantum GM Wall

A tiny on-chain GM wall for the **QMS testnet** (chain 19480), the EVM-compatible
Layer 1 built for the post-quantum era.

Leave one GM message per wallet per UTC day. Streaks, counts and the best
streak are tracked on-chain; messages live in events so the contract stays
cheap to use. The contract holds no funds and has no owner or admin functions.

- **Live site:** https://joydanie.github.io/QMSWall/
- **Contract:** `0x2E4189eEF2eC3B0055723AFBfe7a5cb0fbca7eA7`
- **Explorer:** https://testnet.qmsscan.io/address/0x2E4189eEF2eC3B0055723AFBfe7a5cb0fbca7eA7
- **Deploy tx:** `0x487ce436c765f68d62041be270ab26e3745f0c21a0812f4c6e49bfafb2eb57bf` (block 159482)

Independent community project for the QMS ecosystem. Not affiliated with or
endorsed by the QMS team.

## Why

Every new network needs a first social primitive: a cheap, permanent,
human-readable on-chain action that gives newcomers a reason to connect a
wallet, get testnet tokens, and come back tomorrow. QMSWall is that daily GM
ritual for QMS — streaks make it a habit, events keep it cheap, and the
frontend needs no backend or indexer.

It is a port of [ForgeWall](https://github.com/Joydanie/ForgeWall), the same
GM wall already live on the LitVM LiteForge testnet, adapted for QMS with a
global best-streak tracker added.

## Features

- **Daily GM** — one message (max 140 bytes) per wallet per UTC day, stored
  in the `Gm` event.
- **Leaderboard** — top streaks, ranked by best streak ever reached, then
  total GMs. Built entirely in the browser from on-chain `Gm` events (via the
  explorer API, with a chunked `eth_getLogs` RPC fallback for the QMS RPC
  100-block range limit). No backend, no indexer of ours.
- **Streak milestone badges** — 🌱 First GM · 🔥 3 days · ⚡ 7 days ·
  💎 14 days · 👑 30 days · 🏆 100 days. Shown on the leaderboard and, after
  connecting, for your own wallet with progress to the next badge.
- **Your stats** — current streak and total GMs read from `statsOf(address)`.
- **Recent GMs** — the latest messages from the wall.
- Mobile-friendly single static page; works with any injected EVM wallet
  (MetaMask, Rabby, …) and offers to add the QMS testnet automatically.

## How to use

1. Open https://joydanie.github.io/QMSWall/
2. Click **Connect wallet** and approve switching to (or adding) QMS Testnet.
3. Make sure the wallet holds a little testnet QMS for gas (QMS faucet).
4. Write your GM and click **Send GM**. Come back tomorrow to grow your
   streak — miss a UTC day and the streak resets.

## How it works

- `gm(string message)` — leave today's GM (max 140 bytes, one per UTC day)
- `statsOf(address)` — last GM day, current streak, total GMs
- `hasGmedToday(address)` — whether a wallet already GMed today
- `totalGms()` / `totalUsers()` / `bestStreak()` — global counters
- `Gm` event — carries the message text; the leaderboard and badges are
  derived from these events in the frontend

## Roadmap

- ENS-style display names / profiles for GM users
- Weekly streak highlights
- Explore post-quantum smart accounts (ERC-4337) on QMS as they become
  available, so daily GMs can be sponsored / batched for new users
- Mainnet deployment when QMS mainnet launches

## Develop

Built with [Foundry](https://book.getfoundry.sh/):

```bash
forge test
```

The frontend is a single static `index.html` with no dependencies —
it talks to the QMS RPC / explorer API directly and uses any injected
EVM wallet.

## Network

| | |
|---|---|
| Network | QMS Testnet |
| Chain ID | 19480 |
| Gas token | QMS |
| RPC | https://rpc.testnet.qms.finance |
| Explorer | https://testnet.qmsscan.io |

Testnet only — QMS on this testnet has no monetary value.

## License

MIT
