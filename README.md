> 📊 **free trading signals — daily picks** · [daily picks](https://194-242-56-10.sslip.io/m/gh)

# Binance Futures Automation & Risk Engine

This is a server-native research, paper-trading, risk-management, and validation engine for Binance Global USDⓈ-M Futures, built as part of an AI automation / systems architecture portfolio.

The project began as an automation prototype built with Make.com and was migrated step by step to a self-hosted architecture based on Python, FastAPI, PostgreSQL, Docker, and deterministic safety controls.

> **Current mode: PAPER ONLY.** Hard safety guards intentionally block real order submission.

## What this project shows

- An end-to-end automation architecture
- A migration from SaaS automation workflows to a self-hosted system
- Integration with Binance public REST/WebSocket APIs
- Deterministic risk and position-sizing logic
- Multi-timeframe market analysis
- Paper execution and account simulation
- Event and journal persistence in PostgreSQL
- Dockerized deployment with service health checks
- Fail-closed safety design
- Automated test coverage

## Architecture

```mermaid
flowchart LR
    A[Make.com prototype] --> B[n8n / server migration]
    B --> C[Binance Public REST + WebSocket]
    C --> D[Universe & Market Context]
    D --> E[Shadow Strategy Engine]
    E --> F[Deterministic Risk Engine]
    F --> G[Paper Execution]
    G --> H[(PostgreSQL)]
    C --> I[Exchange Rules / Funding / Liquidity]
    I --> F
    J[Optional Private API Adapter] --> K[Reconciliation & Liquidation Readiness]
    K --> L[Fail-Closed Live Readiness Gates]
```

## Core capabilities

### Market layer

- Public REST and WebSocket data from Binance USDⓈ-M Futures
- Selection of the liquid USDT perpetual universe
- Exchange filters and symbol rules
- Mark-price monitoring
- Funding-rate awareness
- Dynamic slippage estimation based on the order book

### Strategy & research

- Multi-timeframe analysis across 15m / 1h / 4h
- EMA-based trend regime detection
- Breakout confirmation with volume
- ATR-based stop construction
- Market-context scoring
- Shadow signal generation without automatic execution
- Historical backtest endpoint
- Shadow outcome tracking for later calibration

### Risk engine

- Position sizing based on stop distance
- Reward/risk validation
- Daily loss limit
- Hard drawdown limit
- Maximum number of concurrent positions
- Portfolio gross leverage limit
- Margin utilization limit
- Configurable leverage caps
- Exchange-rule normalization
- Liquidation-buffer readiness checks

### Paper execution

- Paper-only position lifecycle
- Fees and configurable slippage
- Funding application
- PnL and equity tracking
- Account snapshots
- Position close monitoring
- PostgreSQL event journal

### Safety & operations

- Hard `PAPER_ONLY` guard
- `LIVE_TRADING_ENABLED=false` requirement
- Scheduled no-new-trades window
- Fresh-market-data requirement
- Fail-closed live-readiness checks
- Optional private Binance adapter for reconciliation/readiness checks
- Docker health checks
- Read-only application filesystem
- Dropped Linux capabilities and `no-new-privileges`

## Stack

- Python 3.12
- FastAPI
- PostgreSQL 16
- Docker / Docker Compose
- Binance Global Futures APIs
- WebSockets
- Pytest

## Test status

Validation for the current server build:

```text
35 passed
```

The Docker services in the running environment were also checked and confirmed healthy before this portfolio snapshot was published.

## Repository structure

```text
app/                 Core application modules
scripts/             Backup and housekeeping utilities
tests/               Automated test suite
Dockerfile            Application container
```
docker-compose.yml    Engine + PostgreSQL services
.env.example          Safe configuration template
docs/                 Architecture and migration notes
```

## Quick start

1. Copy the environment template:

```bash
cp .env.example .env
```

2. Set a strong PostgreSQL password. Binance private API credentials are optional and should remain empty for public-data / paper-only use.

3. Start the stack:

```bash
docker compose up -d --build
```

4. Check health:

```bash
curl http://127.0.0.1:8091/health
```

## Security

Secrets, runtime state, logs, database volumes, and real account data are deliberately excluded from this repository. Never commit `.env`, API keys, tokens, credentials, or database dumps.

The published version is designed to demonstrate architecture and engineering work — not to provide financial advice or a production-ready live trading system.

## Project evolution

See `docs/make-to-server-migration.md` for the migration path from the original Make.com automation to the current self-hosted futures engine.

---

**Built by Emircan Dokumacı** as part of an AI Automation / Systems Architecture portfolio.


---

**📡 free trading signals — daily picks** → https://194-242-56-10.sslip.io/m/gh
