# Incident Pulse

A real-time status & incident command center built for **CodeStorm** with **Serverpod 4.2.0** (Dart backend, PostgreSQL, typed WebSocket streams) and a sharp, architectural dark-mode **Flutter Web** dashboard—deployed live on **Serverpod Cloud**.

## Live Deployment

- **Web Dashboard:** [https://incident-pulse-cs.serverpod.space/](https://incident-pulse-cs.serverpod.space/)
- **API Server:** [https://incident-pulse-cs.api.serverpod.space/](https://incident-pulse-cs.api.serverpod.space/)
- **Demo Video (48s walkthrough, H.264/AAC):** [Watch in sidebar](https://incident-pulse-cs.serverpod.space/) or [direct MP4](https://incident-pulse-cs.serverpod.space/assets/incident_pulse_demo.mp4)

> No login wall — judges land straight on the live command center in **Guest Demo Mode**.

---

## Key Features

- **Real-Time WebSocket Streaming (`PulseStreamEndpoint`):** Serverpod typed `Stream<PulseEvent>` backed by `session.messages` (`MessageScope.auto`) broadcasts every service, incident, and timeline update instantaneously across connected browser tabs—complete with exponential-backoff reconnection and a pulsing `LIVE` / `RECONNECTING` badge.
- **One-Click Live Demo Mode (`Simulate Outage` & `Resolve`):** Prominent header CTA triggers a realistic rotating `SEV1`/`SEV2` incident (DB pool exhaustion, edge 502s, cache stampede, webhook backlog, TLS rotation), updates KPIs, 30-day SLA matrix ticks, incident table, and terminal log in real time. Clicking **Resolve** closes the incident, appends a resolution update, and restores service status and SLA uptime.
- **One-Click Auto Post-Mortem Markdown Generator:** `IncidentEndpoint.generatePostMortem(int incidentId)` builds a structured, shareable Markdown post-mortem report directly from PostgreSQL records (severity header, affected service & region, MTTR duration, chronological timeline with authors and UTC timestamps, mitigation summary, and follow-up checklist)—zero external AI API key required. Rendered inside a terminal-styled modal with one-click **Copy Markdown**.
- **Guest Demo Safety & Per-Session Rate Limiting:**
  - In-memory **60 mutations/min per-session token bucket** (refilling continuously at 1 token/sec and resetting after 1 min of inactivity) keyed by a per-tab `sessionStorage` token sent via the CORS-whitelisted `X-Requested-With` header—so multiple judges on shared campus WiFi never lock each other out.
  - Core seeded demo services (`api-gateway`, `auth-sessions`, `billing-workers`, `realtime-streamer`) are protected from accidental deletion.
  - 4–5s idempotency guards on `create` and `simulateOutage` prevent duplicate incidents on rapid double-clicks.
- **Embedded 48s Demo Video Walkthrough:** Linked directly under **Resources → Demo Video** in the left sidebar via a native HTML5 `<video controls playsinline>` player (zero media-player bundle bloat, `og-image.png` poster, `206 Partial Content` scrubbing).
- **Obsidian Command-Center UI:** Deep Zinc/obsidian palette (`#0A0A0B` canvas, `#111113` surfaces, `1px` `#222225` hairlines, semantic emerald/amber/red/cyan accents only), `Inter` + `JetBrains Mono` (slashed zeros & tabular figures), compact horizontal metric strip, 30-day SLA uptime bar matrix, recessed terminal log viewer, hanging-quote timeline notes, obsidian shimmer skeleton loaders, explicit keyboard Tab focus rings, and responsive zero-horizontal-overflow mobile layout.

---

## Architecture & Data Model

Three core `.spy.yaml` table models linked by bidirectional one-to-many relations with cascading deletes:

```mermaid
erDiagram
    SERVICE ||--o{ INCIDENT : "service_incidents (onDelete=Cascade)"
    INCIDENT ||--o{ STATUS_UPDATE : "incident_updates (onDelete=Cascade)"

    SERVICE {
        int id PK
        string name
        string slug UK
        string category
        string endpointUrl
        ServiceStatus status
        double uptimePercent
        datetime createdAt
        datetime updatedAt
    }

    INCIDENT {
        int id PK
        int serviceId FK
        string title
        string summary
        IncidentSeverity severity
        IncidentState state
        string affectedRegion
        string assignee
        datetime startedAt
        datetime resolvedAt
        datetime updatedAt
    }

    STATUS_UPDATE {
        int id PK
        int incidentId FK
        string message
        string author
        IncidentState stateAfter
        datetime createdAt
    }
```

Additional protocol definitions:
- Enums (`serialized: byName`): `ServiceStatus`, `IncidentSeverity`, `IncidentState`
- Real-time stream DTO (non-table): `PulseEvent`

## Folder Structure

```text
incident_pulse/
├── incident_pulse_server/
│   ├── config/                      # generator.yaml, env configs, passwords.yaml.example
│   ├── docker-compose.yaml          # Local PostgreSQL (8090) & Redis (8091)
│   ├── scloud.yaml                  # Serverpod Cloud project config & pre_deploy hooks
│   ├── .scloudignore                # Opts web/** and lib/src/generated/** into uploads
│   ├── migrations/                  # Database migrations
│   ├── bin/main.dart                # Server entrypoint
│   └── lib/
│       ├── server.dart              # Serverpod bootstrap + FlutterRoute web hosting
│       └── src/
│           ├── models/              # .spy.yaml core models, enums, PulseEvent DTO
│           ├── services/            # SlugUtils, PulseBroadcaster, ServiceHealthSync,
│           │                        # DemoSimulator, DemoProtection,
│           │                        # MutationRateLimiter, PostMortemGenerator
│           ├── endpoints/           # ServiceEndpoint, IncidentEndpoint,
│           │                        # StatusUpdateEndpoint, PulseStreamEndpoint
│           └── generated/           # Generated by `serverpod generate`
├── incident_pulse_client/           # Generated Serverpod Dart client
└── incident_pulse_flutter/
    ├── web/
    │   ├── index.html               # Title, Open Graph & Twitter Card metadata
    │   ├── og-image.png             # 1200x630 social preview image
    │   └── assets/
    │       └── incident_pulse_demo.mp4  # 48.5s H.264/AAC walkthrough (1.54 MB)
    └── lib/
        ├── core/                    # Theme tokens, EnvConfig, session-token Client factory, TimeFormat
        ├── state/                   # PulseController (ChangeNotifier + WebSocket reconnect)
        ├── widgets/                 # MetricStrip, UptimeBarMatrix, TerminalLogViewer,
        │                            # DashboardSkeleton, FocusRingInkWell, SidebarNav, badges
        └── features/                # Overview, Services, Incidents, Timeline Drawer,
                                     # PostMortemDialog, DemoVideoDialog, Live Stream
```

## Endpoints

| Endpoint | Client Accessor | Methods |
|---|---|---|
| `ServiceEndpoint` | `client.service` | `list`, `getById`, `create`, `update`, `delete` (protected demo slugs), `seedDemoData` |
| `IncidentEndpoint` | `client.incident` | `list`, `getById`, `create`, `update`, `delete`, `simulateOutage`, `quickResolve`, `generatePostMortem` |
| `StatusUpdateEndpoint` | `client.statusUpdate` | `listByIncident`, `getById`, `create`, `update`, `delete` |
| `PulseStreamEndpoint` | `client.pulseStream` | `subscribe({int? serviceId})` → `Stream<PulseEvent>` |

---

## Local Setup

### Prerequisites
- Flutter SDK `>= 3.32` (Dart `>= 3.12`)
- Serverpod CLI `4.2.0` (`dart install serverpod_cli`)
- Docker Desktop (for local Postgres / optional Redis)

### 1. Create Local Passwords & Start Postgres

```powershell
cd incident_pulse_server
Copy-Item config\passwords.yaml.example config\passwords.yaml
docker compose up -d postgres
```

*(Optionally start Redis with `docker compose up -d` and set `redis.enabled: true` in `config/development.yaml`.)*

### 2. Install Dependencies & Generate Protocol Code

```powershell
cd incident_pulse_server
dart pub get
serverpod generate
serverpod create-migration

cd ..\incident_pulse_client
dart pub get

cd ..\incident_pulse_flutter
flutter pub get
```

### 3. Run Locally

Terminal 1 (backend + migrations):
```powershell
cd incident_pulse_server
dart bin\main.dart --apply-migrations
```

Terminal 2 (Flutter Web dashboard):
```powershell
cd incident_pulse_flutter
flutter run -d chrome
```

### 4. Deploy to Serverpod Cloud

```powershell
cd incident_pulse_server
serverpod cloud auth login
serverpod cloud project link <YOUR_PROJECT_ID>
serverpod cloud deploy
```

`scloud.yaml` runs `serverpod generate` and `serverpod run flutter_build` automatically via `project.scripts.pre_deploy`, outputting the release web bundle (including `assets/incident_pulse_demo.mp4` and `og-image.png`) into `incident_pulse_server/web/app/`.
