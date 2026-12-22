# Hands-Free Guide · ARA 3849

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

<img src="assets/logo.svg" width="84" align="right" alt="Hands-Free Guide logo">

**Interactive guide to voice commands good practices with examples and frequently asked questions.** Crystal, local-first, trilingual (EN/PT/ES).

## What it does

Interactive guide to voice commands good practices with examples and frequently asked questions. The demo is offline and deterministic: same input, same output, every time.

- Good practice examples should show the before and after, not only the rule.
- Frequently asked questions are best written from real questions people asked.
- Plain language is an accessibility feature, not a simplification for its own sake.
- Link every recommendation to a way to test it with the people affected.

![Screenshot](assets/print.png)

## Run it

You need [Crystal](https://crystal-lang.org/install/) 1.10+ (no shards, stdlib only).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Then open <http://127.0.0.1:38490> — EN by default, PT/ES in the selector (preference saved).

## Real example (deterministic demo)

Inputs (see `exemplo/entrada.json`):

- **Guide topics** = `17.0`
- **Minutes per topic** = `44.0`
- **Frequently asked questions** = `20.0`
- **Worked examples** = `10.0`

Outputs:

- **Reading time (min)**: `748.0`
- **Topics + FAQs + examples**: `47.0`
- **Examples per topic**: `0.59`
- **Reading time (hours)**: `12.47`

```console
$ ./bin/ara3849 demo
Hands-Free Guide
{"agent": "ara3849", "name": "Hands-Free Guide", "inputs": [17.0, 44.0, 20.0, 10.0], "result": [748.0, 47.0, 0.59, 12.47]}
$ ./bin/ara3849 calculate 17.0 44.0 20.0 10.0 3
```

![Headline figure by variant](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara3849","port":38490}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Architecture

Single Crystal program: pure calculation core, CLI, and a stdlib `HTTP::Server` bound to `127.0.0.1` only. The trilingual page (EN default, PT, ES, preference saved in `localStorage`) is embedded in the binary; the same formula runs in the browser, the CLI and `POST /api/calculate`, and specs pin all three to the same numbers.

## Privacy

Local-first and private: no account, no cloud, no telemetry, no external requests. Your numbers never leave this machine.

## Honest limits

Planning and practice aid, not a professional accessibility audit and not health advice: every number is one you type, the demo is deterministic offline, and no assistive technology, screen reader, captioning or sign-language service runs inside this agent. Real accessibility is verified with disabled people using their own technology; legal duties (for example WCAG conformance claims or local accessibility law) need qualified professionals and official sources.

## Tests

`make check` runs `crystal tool format --check`, `crystal spec` (core math, variant factor, validation, trilingual page, accessibility example - skip link, visible focus, aria-live, reduced motion, alt text - linked READMEs, deterministic chart), the demo, a chart diff and a clean build.

## License

MIT © 2026 allyxzs. Part of the ARA family (38xx · Accessibility, Inclusion & Independent Living).
