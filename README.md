# Urban Water & Floods Chronicler · ARA 6063

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara6063/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara6063/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Urban Water & Floods Chronicler logo">

**Diary of heavy rains and disruptions.** Crystal, local-first, trilingual (EN/PT/ES).

## What it does

Diary of heavy rains and disruptions. The demo is offline and deterministic: same input, same output, every time.

- Date, duration, streets affected and what helped: a plain rain diary turns scattered memories into a pattern neighbors and the city can use.
- Write from a safe place after the rain; the diary never replaces official alerts, and in an emergency call the emergency services.
- Progress is information, not pressure: a slower city week is data for the plan, and real life sets the pace before any deadline.
- Everything stays on this device: export a local JSON backup you control; nothing about your neighbors, your home or you is sent anywhere.

![Screenshot](assets/print.png)

## Run it

You need [Crystal](https://crystal-lang.org/install/) 1.10+ (no shards, stdlib only).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Then open <http://127.0.0.1:60630> — EN by default, PT/ES in the selector (preference saved).

## Real example (deterministic demo)

Inputs (see `exemplo/entrada.json`):

- **Heavy-rain days to log this year** = `120.0`
- **Entries already written** = `45.0`
- **Entries written per week** = `5.0`
- **Weeks of diary keeping** = `12.0`

Outputs:

- **Entries still to write**: `75.0`
- **Needed per week**: `6.25`
- **Projected entries**: `105.0`
- **Diary progress (%)**: `37.5`

```console
$ ./bin/ara6063 demo
Urban Water & Floods Chronicler
{"agent": "ara6063", "name": "Urban Water & Floods Chronicler", "inputs": [120.0, 45.0, 5.0, 12.0], "result": [75.0, 6.25, 105.0, 37.5]}
$ ./bin/ara6063 calculate 120.0 45.0 5.0 12.0 1
```

![Headline figure by pace](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara6063","port":60630}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Architecture

Single Crystal program: pure calculation core, CLI, and a stdlib `HTTP::Server` bound to `127.0.0.1` only. The trilingual page (EN default, PT, ES, preference saved in `localStorage`) is embedded in the binary; the same formula runs in the browser, the CLI and `POST /api/calculate`, and specs pin all three to the same numbers.

## Privacy

Local-first and private: no account, no cloud, no telemetry, no external requests. Your neighbors, home and notes never leave this machine; export and import are local JSON files you control.

## Honest limits

Educational, local-first tool: no accounts, no tracking, nothing leaves this device; no data about neighbors or your home is sent anywhere. It does not replace a qualified professional or emergency services and gives no personalized health or safety recommendation. Health and emergencies are educational only: in an emergency, call the emergency services. It does not replace Civil Defense or emergency services: in a flood, follow official guidance and never cross flooded streets. Write from a safe place after the rain; the diary never replaces official alerts, and in an emergency call the emergency services.

## Tests

`make check` runs `crystal tool format --check`, `crystal spec` (core math with a hand-checked case, pace factor, validation, educational limits in the three languages, local export/import, trilingual page, accessibility example - skip link, visible focus, aria-live, reduced motion, alt text - linked READMEs, deterministic chart), the demo, a chart diff and a clean build.

## License

MIT © 2026 allyxzs. Part of the ARA family (60xx · Neighborhood, City & Urban Life).
