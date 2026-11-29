# Awesome Self-Hosted Docker Compose Templates (416 Ready-to-Deploy Apps)

A curated collection of **416** production-ready **Docker Compose** setups and templates for self-hosted, open-source applications. Deploy popular tools for AI & LLMs, analytics, automation, databases, DevTools, media streaming, monitoring, security, and productivity on your own VPS, homelab, or cloud server in minutes.

## Why Use These Docker Compose Setups?

- **416+ Ready-to-Use Stacks**: Pre-configured `compose.yml` and `.env.example` files for self-hosting open-source software without manual boilerplate.
- **Automated Secret & Env Generation**: Cross-platform setup scripts (`setup.sh`, `setup.ps1`, `setup.bat`) automatically copy `.env.example` to `.env` and generate secure random secrets (`alnum`, `hex`, `base64`).
- **Portable & Vendor-Neutral**: Standard Docker Compose v2 configurations that run anywhere—Linux, macOS, Windows, bare-metal servers, homelabs, or cloud VMs.
- **Per-App Documentation**: Every directory includes its own `README.md` with configuration notes, ports, and environment variables.

## Categories Covered

- **AI & Machine Learning**: Local LLMs, RAG pipelines, AI agents, vector databases, and chat UIs (Open WebUI, Dify, Flowise, Langfuse, Chroma, Qdrant).
- **Automation & Workflows**: No-code automation, background job queues, and smart home hubs (n8n, Activepieces, Windmill, Home Assistant).
- **Analytics & Monitoring**: Privacy-friendly web analytics, uptime monitors, log viewers, and observability stacks (Umami, Plausible, Grafana, Uptime Kuma, Beszel, SigNoz).
- **Auth, Security & VPN**: Identity providers, password managers, secret vaults, and overlay networks (Authentik, Keycloak, Vaultwarden, Infisical, WireGuard, NetBird).
- **Databases, Storage & Backups**: Self-hosted DBaaS, S3-compatible object storage, file sync, and encrypted backups (Supabase, PocketBase, Nextcloud, MinIO, Garage, Duplicati).
- **DevTools & Git**: Self-hosted Git forges, CI/CD runners, API clients, and remote IDEs (Forgejo, Gitea, GitLab, Code-Server, Portainer, Dozzle).
- **Media, CMS & Productivity**: Media servers, photo management, wikis, CRMs, and project management (Jellyfin, Immich, Ghost, Directus, Affine, Plane, Paperless-ngx).

## Prerequisites

- [Docker Engine](https://docs.docker.com/engine/install/)
- [Docker Compose v2+](https://docs.docker.com/compose/install/) (`docker compose`)

## Getting Started

You can either deploy a **single app** directly using `curl` (without cloning the entire repository) or **clone the full repository** to use the automated secret-generation scripts.

### Method 1: Deploy a Single App (Using `curl`)

Ideal if you only want to run one app without downloading all 416+ templates. Replace `<folder_name>` with any app folder from the [Available Setups](#available-setups-416) table (for example, `uptime-kuma` or `actualbudget`):

1. **Create a directory and download the files**
   ```bash
   mkdir <folder_name> && cd <folder_name>
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/<folder_name>/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/<folder_name>/.env.example
   ```

2. **Create and configure `.env`**
   ```bash
   cp .env.example .env
   ```
   Open `.env` and customize domains, ports, or credentials. If the file contains any `generate_random_key:<type>|<length>` placeholders (e.g. `generate_random_key:alnum|32`), replace them with your own secure random values (for example using `openssl rand -hex 16`).

3. **Start the containers**
   ```bash
   docker compose up -d
   ```

4. **Stop the containers**
   ```bash
   docker compose down
   ```

---

### Method 2: Clone the Full Repository (With Automated Setup Scripts)

1. **Clone the Repository**
   ```bash
   git clone https://github.com/softono/awesome-docker-apps.git
   cd awesome-docker-apps
   ```

2. **Initialize the Setup**
   Use the provided setup script to copy `.env.example` to `.env` and automatically generate secure random keys for any `generate_random_key:<type>|<length>` values (`alnum`, `hex`, or `base64`):

   **Linux / macOS / Git Bash:**
   ```bash
   ./scripts/setup.sh <folder_name>
   ```

   **Windows (PowerShell):**
   ```powershell
   .\scripts\setup.ps1 <folder_name>
   ```

   **Windows (Command Prompt):**
   ```cmd
   scripts\setup.bat <folder_name>
   ```

   Or copy `.env.example` to `.env` and edit it manually:
   ```bash
   cp <folder_name>/.env.example <folder_name>/.env
   ```

3. **Review Environment Variables**
   Open `<folder_name>/.env` and customize any domains, ports, or credentials as needed.

4. **Start the Containers**
   ```bash
   cd <folder_name>
   docker compose up -d
   ```

5. **Stop the Containers**
   ```bash
   docker compose down
   ```

## Useful Docker Compose Commands

| Action | Command |
| --- | --- |
| View running containers | `docker compose ps` |
| Stream container logs | `docker compose logs -f` |
| Pull latest images & recreate | `docker compose pull && docker compose up -d` |
| Stop and remove containers (keep volumes) | `docker compose down` |

## Available Setups (416)

| App | Category | Port | Description |
| --- | --- | --- | --- |
| [`9router`](./9router/README.md) | `ai` | `20128` | Free AI coding gateway. Routes Claude Code, Codex, Cursor, Cline, Copilot requests to 40+ LLM providers with auto-fallback and token savings. |
| [`activepieces`](./activepieces/README.md) | `automation` | `80` | Open source no-code business automation. |
| [`actualbudget`](./actualbudget/README.md) | `finance` | `5006` | A local-first personal finance app. |
| [`affine`](./affine/README.md) | `productivity` | `3010` | Affine is an open-source, all-in-one workspace and OS for knowledge management, a Notion/Miro alternative. |
| [`airbyte`](./airbyte/README.md) | `analytics` | `8001` | Open-source data movement for ELT pipelines and AI agents. |
| [`alexandrie`](./alexandrie/README.md) | `productivity` | `8200` | A powerful Markdown workspace designed for speed, clarity, and creativity. |
| [`altcha`](./altcha/README.md) | `security` | `8080` | ALTCHA Sentinel protects websites and APIs from spam, bots, and abuse. |
| [`anythingllm`](./anythingllm/README.md) | `ai` | `3001` | AnythingLLM is the easiest to use, all-in-one AI application that can do RAG, AI Agents, and much more with no code or infrastructure headaches. |
| [`appflowy`](./appflowy/README.md) | `productivity` | `80` | AppFlowy is the AI collaborative workspace where you achieve more without losing control of your data. |
| [`apprise-api`](./apprise-api/README.md) | `automation` | `8000` | Push Notifications API |
| [`appsmith`](./appsmith/README.md) | `productivity` | `80` | A low-code application platform for building internal tools. |
| [`appwrite`](./appwrite/README.md) | `backend` | `80` | A backend-as-a-service platform that simplifies the web & mobile app development. |
| [`argilla`](./argilla/README.md) | `ai` | `6900` | Argilla is a collaboration tool for AI engineers and domain experts who need to build high-quality datasets for their projects. |
| [`audiobookshelf`](./audiobookshelf/README.md) | `media` | `80` | Self-hosted audiobook, ebook, and podcast server |
| [`authentik`](./authentik/README.md) | `auth` | `9000` | An open-source Identity Provider, focused on flexibility and versatility. |
| [`autobase`](./autobase/README.md) | `database` | `80` | Autobase for PostgreSQL® is an open-source alternative to cloud-managed databases (self-hosted DBaaS). |
| [`azimutt`](./azimutt/README.md) | `productivity` | `4000` | Next-Gen ERD: Design, Explore, Document and Analyze your database. |
| [`babybuddy`](./babybuddy/README.md) | `productivity` | `8000` | It helps parents track their baby's daily activities, growth, and health with ease. |
| [`backrest`](./backrest/README.md) | `storage` | `9898` | Backrest is a web UI and orchestrator for restic backup. |
| [`bento-pdf`](./bento-pdf/README.md) | `productivity` | `8080` | Process PDFs entirely in your browser. No uploads. No servers. Complete privacy. |
| [`beszel`](./beszel/README.md) | `monitoring` | `8090` | A lightweight server resource monitoring hub with historical data, docker stats, and alerts. |
| [`beszel-agent`](./beszel-agent/README.md) | `monitoring` | `-` | Monitoring agent for Beszel |
| [`bitcoin-core`](./bitcoin-core/README.md) | `backend` | `-` | A self-hosted Bitcoin Core full node. |
| [`bluesky-pds`](./bluesky-pds/README.md) | `backend` | `3000` | Bluesky PDS (Personal Data Server) |
| [`bookstack`](./bookstack/README.md) | `cms` | `80` | BookStack is a simple, self-hosted, easy-to-use platform for organising and storing information |
| [`browserless`](./browserless/README.md) | `devtools` | `3000` | A headless Chrome browser as a service. |
| [`budge`](./budge/README.md) | `finance` | `80` | A budgeting personal finance app. |
| [`budibase`](./budibase/README.md) | `automation` | `10000` | Low code platform for building business apps and workflows in minutes. Supports PostgreSQL, MySQL, MSSQL, MongoDB, Rest API, Docker, K8s, and more. |
| [`bugsink`](./bugsink/README.md) | `monitoring` | `8000` | Self-hosted Error Tracking. |
| [`bulwark`](./bulwark/README.md) | `Mail` | `3000` | Modern webmail platform |
| [`buzz`](./buzz/README.md) | `messaging` | `3000` | Self-hostable workspace where humans and AI agents collaborate on a Nostr relay you own. |
| [`calcom`](./calcom/README.md) | `productivity` | `3000` | Scheduling infrastructure for everyone. |
| [`calibre-web`](./calibre-web/README.md) | `media` | `8083` | Calibre-web is a web app providing a clean interface for browsing, reading and downloading eBooks. |
| [`calibre-web-automated-book-downloader`](./calibre-web-automated-book-downloader/README.md) | `media` | `8083` | An intuitive web interface for searching and requesting book downloads, designed to work seamlessly with Calibre-Web-Automated. |
| [`cap`](./cap/README.md) | `media` | `5679` | Cap is the open source alternative to Loom. Lightweight, powerful, and cross-platform. Record and share in seconds. |
| [`cap-captcha`](./cap-captcha/README.md) | `security` | `3000` | The self-hosted CAPTCHA for the modern web. |
| [`castopod`](./castopod/README.md) | `media` | `8080` | Castopod is a free & open-source hosting platform made for podcasters who want engage and interact with their audience. |
| [`celld`](./celld/README.md) | `backend` | `8080` | Self-hosted, distributed Durable Objects powered by Deno. |
| [`changedetection`](./changedetection/README.md) | `monitoring` | `5000` | Website change detection monitor and notifications. |
| [`chaskiq`](./chaskiq/README.md) | `helpdesk` | `3000` | Chaskiq is an messaging platform for marketing, support & sales |
| [`chatwoot`](./chatwoot/README.md) | `helpdesk` | `3000` | Delightful customer relationships at scale. |
| [`checkmate`](./checkmate/README.md) | `monitoring` | `52345` | An open source server and websites monitoring application |
| [`chibisafe`](./chibisafe/README.md) | `storage` | `80` | A beautiful and performant vault to save all your files in the cloud. |
| [`chroma`](./chroma/README.md) | `ai` | `8000` | Chroma is the open-source search and retrieval database for AI applications. |
| [`classicpress-with-mariadb`](./classicpress-with-mariadb/README.md) | `cms` | `80` | A lightweight, stable, instantly familiar free open-source content management system, based on WordPress without the block editor (Gutenberg). |
| [`classicpress-with-mysql`](./classicpress-with-mysql/README.md) | `cms` | `80` | A lightweight, stable, instantly familiar free open-source content management system, based on WordPress without the block editor (Gutenberg). |
| [`classicpress-without-database`](./classicpress-without-database/README.md) | `cms` | `80` | A lightweight, stable, instantly familiar free open-source content management system, based on WordPress without the block editor (Gutenberg). |
| [`classroomio`](./classroomio/README.md) | `lms` | `3082` | Open-source LMS to build and teach courses with lessons, quizzes, certificates, student management, and an AI tutor. |
| [`cloudbeaver`](./cloudbeaver/README.md) | `devtools` | `8978` | CloudBeaver is a lightweight web application designed for comprehensive data management. |
| [`cloudflare-ddns`](./cloudflare-ddns/README.md) | `automation` | `-` | A small, feature-rich, and robust Cloudflare DDNS updater. |
| [`cloudflared`](./cloudflared/README.md) | `proxy` | `-` | Client for Cloudflare Tunnel, a daemon that exposes private services through the Cloudflare edge. |
| [`cloudreve`](./cloudreve/README.md) | `storage` | `5212` | A self-hosted file management and sharing system. |
| [`cockpit`](./cockpit/README.md) | `cms` | `80` | Cockpit is a headless content platform that is lightweight, fast and ready for takeoff. |
| [`code-server`](./code-server/README.md) | `devtools` | `8443` | Code-Server is a web-based code editor that enables remote coding and collaboration from any device, anywhere. |
| [`coder`](./coder/README.md) | `devtools` | `7080` | Coder is an open-source platform for creating and managing cloud development environments on your infrastructure, with the tools and IDEs your developers already love. |
| [`codimd`](./codimd/README.md) | `productivity` | `3000` | Realtime collaborative markdown notes on all platforms |
| [`convertx`](./convertx/README.md) | `backend` | `3000` | A self-hosted online file converter. Supports over a thousand different formats. |
| [`convex`](./convex/README.md) | `backend` | `6791` | Convex is the open-source reactive database for app developers. |
| [`cryptgeon`](./cryptgeon/README.md) | `security` | `8000` | Secure note / file sharing service inspired by PrivNote. |
| [`cyberchef`](./cyberchef/README.md) | `security` | `8080` | The Cyber Swiss Army Knife - a web app for encryption, encoding, compression and data analysis |
| [`dashy`](./dashy/README.md) | `productivity` | `8080` | A self-hostable personal dashboard built for you. Includes status-checking, widgets, themes, icon packs, a UI editor and tons more! |
| [`databasus`](./databasus/README.md) | `devtools` | `4005` | Databasus is a free, open source and self-hosted tool to backup PostgreSQL, MySQL, and MongoDB. |
| [`dbx`](./dbx/README.md) | `database` | `4224` | Lightweight database client supporting more than 90 databases. |
| [`deno-kv`](./deno-kv/README.md) | `database` | `4512` | The Denoland key-value database |
| [`dify`](./dify/README.md) | `ai` | `80` | Dify is an open-source LLM app development platform. Dify's intuitive interface combines AI workflow, RAG pipeline, agent capabilities, model management, observability features and more, letting you quickly go from prototype to production. |
| [`directus`](./directus/README.md) | `cms` | `8055` | Directus wraps databases with a dynamic API, and provides an intuitive app for managing its content. |
| [`directus-with-postgresql`](./directus-with-postgresql/README.md) | `cms` | `8055` | Directus wraps databases with a dynamic API, and provides an intuitive app for managing its content. |
| [`diun`](./diun/README.md) | `automation` | `-` | Docker Image Update Notifier is a CLI application to receive notifications when a Docker image is updated on a Docker registry. |
| [`docker-registry`](./docker-registry/README.md) | `devtools` | `5000` | The Docker Registry lets you distribute Docker images. |
| [`docling`](./docling/README.md) | `ai` | `5001` | Convert documents (PDF, DOCX, PPTX, images, HTML) to Markdown, JSON, and more using AI-powered document processing. |
| [`docmost`](./docmost/README.md) | `productivity` | `3000` | Open-source collaborative wiki and documentation software |
| [`documenso`](./documenso/README.md) | `productivity` | `3000` | Document signing, finally open source |
| [`docuseal`](./docuseal/README.md) | `productivity` | `3000` | Document Signing for Everyone free forever for individuals, extensible for businesses and developers. Open Source Alternative to DocuSign, PandaDoc and more. |
| [`docuseal-with-postgres`](./docuseal-with-postgres/README.md) | `productivity` | `3000` | Document Signing for Everyone free forever for individuals, extensible for businesses and developers. Open Source Alternative to DocuSign, PandaDoc and more. |
| [`dograh`](./dograh/README.md) | `ai` | `3010` | Dograh is an open-source, self-hostable voice AI platform (an alternative to Vapi/Retell) with a visual workflow builder, MCP support, and telephony integrations. |
| [`dokuwiki`](./dokuwiki/README.md) | `cms` | `80` | A lightweight and easy-to-use wiki platform for creating and managing documentation and knowledge bases. |
| [`dolibarr`](./dolibarr/README.md) | `productivity` | `80` | Dolibarr is a modern software package to manage your organization's activity (contacts, quotes, invoices, orders, stocks, agenda, hr, expense reports, accountancy, ecm, manufacturing, ...). |
| [`dozzle`](./dozzle/README.md) | `devtools` | `8080` | Dozzle is a simple and lightweight web UI for Docker logs. |
| [`dozzle-with-auth`](./dozzle-with-auth/README.md) | `devtools` | `8080` | Dozzle is a simple and lightweight web UI for Docker logs. |
| [`drizzle-gateway`](./drizzle-gateway/README.md) | `devtools` | `4983` | Free self-hosted Drizzle Studio on steroids |
| [`drupal-with-postgresql`](./drupal-with-postgresql/README.md) | `cms` | `80` | Drupal is a free and open-source web content management system written in PHP and distributed under the GNU General Public License. |
| [`duplicati`](./duplicati/README.md) | `storage` | `8200` | Duplicati is a backup solution, allowing you to make scheduled backups with encryption. |
| [`easyappointments`](./easyappointments/README.md) | `productivity` | `80` | Schedule Anything. Let's start with easy! Get the best free online appointment scheduler on your server, today. |
| [`edgedb`](./edgedb/README.md) | `database` | `5656` | An open-source database designed as a spiritual successor to SQL and the relational paradigm. Powered by the Postgres query engine under the hood. |
| [`elasticsearch`](./elasticsearch/README.md) | `search` | `9200` | Elasticsearch is free and Open Source, Distributed, RESTful Search Engine. |
| [`elasticsearch-with-kibana`](./elasticsearch-with-kibana/README.md) | `monitoring` | `5601` | Elastic + Kibana is a Free and Open Source Search, Monitoring, and Visualization Stack |
| [`electricsql`](./electricsql/README.md) | `backend` | `3000` | Sync shape-based subsets of your Postgres data over HTTP. |
| [`emby`](./emby/README.md) | `media` | `8096` | A media server software that allows you to organize, stream, and access your multimedia content effortlessly. |
| [`embystat`](./embystat/README.md) | `analytics` | `6555` | EmbyStat is a web analytics tool, designed to provide insight into website traffic and user behavior. |
| [`emqx-enterprise`](./emqx-enterprise/README.md) | `Networking` | `18083` | Open-source MQTT broker for IoT, IIoT, and connected vehicles. |
| [`engram`](./engram/README.md) | `ai` | `8080` | Persistent memory sync server for AI coding agents (MCP). |
| [`ente-photos`](./ente-photos/README.md) | `media` | `8080` | Ente Photos is a fully open source, End to End Encrypted alternative to Google Photos and Apple Photos. |
| [`ente-photos-with-s3`](./ente-photos-with-s3/README.md) | `media` | `8080` | Ente Photos is a fully open source, End to End Encrypted alternative to Google Photos and Apple Photos. |
| [`esphome`](./esphome/README.md) | `automation` | `6052` | Smart Home Made Simple. |
| [`espocrm`](./espocrm/README.md) | `productivity` | `80` | EspoCRM is a free and open-source CRM platform. |
| [`evolution-api`](./evolution-api/README.md) | `backend` | `8080` | Multi-platform messaging (whatsapp and more) integration API |
| [`excalidraw`](./excalidraw/README.md) | `productivity` | `80` | Virtual whiteboard for sketching hand-drawn like diagrams |
| [`executor`](./executor/README.md) | `development` | `4788` | Self-hosted AI agent integrations and code execution server. |
| [`faraday`](./faraday/README.md) | `security` | `5985` | Faraday is a powerful, open-source, web-based vulnerability management tool. |
| [`fider`](./fider/README.md) | `productivity` | `3000` | Fider is a feedback platform for collecting and managing user feedback. |
| [`filebrowser`](./filebrowser/README.md) | `storage` | `80` | FileBrowser is a web-based file manager and file explorer with a user-friendly interface. |
| [`fileflows`](./fileflows/README.md) | `media` | `5000` | FileFlows can drastically reduce your files, up to 90%, saving you space and money. No need to buy more hard drives, just shrink your files and start saving. |
| [`firefly`](./firefly/README.md) | `finance` | `8080` | A personal finances manager that can help you save money. |
| [`firefox`](./firefox/README.md) | `productivity` | `5800` | Fast, private, and self-hosted secure browser for browsing without limits. |
| [`fizzy`](./fizzy/README.md) | `productivity` | `80` | Kanban tracking tool for issues and ideas by 37signals |
| [`flipt`](./flipt/README.md) | `backend` | `8080` | Flipt is a fully managed feature flag solution that enables you to keep your feature flags and remote config next to your code in Git. |
| [`flowise`](./flowise/README.md) | `ai` | `3001` | Flowise is an open source low-code tool for developers to build customized LLM orchestration flows & AI agents. |
| [`flowise-with-databases`](./flowise-with-databases/README.md) | `ai` | `3001` | Flowise is an open source low-code tool for developers to build customized LLM orchestration flows & AI agents. Also deploys Redis, Postgres and other services. |
| [`forgejo`](./forgejo/README.md) | `git` | `3000` | Forgejo is a self-hosted lightweight software forge. Easy to install and low maintenance, it just does the job. |
| [`forgejo-with-mariadb`](./forgejo-with-mariadb/README.md) | `git` | `3000` | Forgejo is a self-hosted lightweight software forge. Easy to install and low maintenance, it just does the job. |
| [`forgejo-with-mysql`](./forgejo-with-mysql/README.md) | `git` | `3000` | Forgejo is a self-hosted lightweight software forge. Easy to install and low maintenance, it just does the job. |
| [`forgejo-with-postgresql`](./forgejo-with-postgresql/README.md) | `git` | `3000` | Forgejo is a self-hosted lightweight software forge. Easy to install and low maintenance, it just does the job. |
| [`forgejo-with-runner`](./forgejo-with-runner/README.md) | `git` | `3000` | Forgejo is a self-hosted lightweight software forge. Easy to install and low maintenance, it just does the job. |
| [`forgejo-with-runner-with-mariadb`](./forgejo-with-runner-with-mariadb/README.md) | `git` | `3000` | Forgejo is a self-hosted lightweight software forge. Easy to install and low maintenance, it just does the job. |
| [`forgejo-with-runner-with-mysql`](./forgejo-with-runner-with-mysql/README.md) | `git` | `3000` | Forgejo is a self-hosted lightweight software forge. Easy to install and low maintenance, it just does the job. |
| [`forgejo-with-runner-with-postgresql`](./forgejo-with-runner-with-postgresql/README.md) | `git` | `3000` | Forgejo is a self-hosted lightweight software forge. Easy to install and low maintenance, it just does the job. |
| [`formbricks`](./formbricks/README.md) | `productivity` | `3000` | Open Source Survey Platform |
| [`foundryvtt`](./foundryvtt/README.md) | `games` | `30000` | Foundry Virtual Tabletop is a self-hosted & modern roleplaying platform |
| [`freescout`](./freescout/README.md) | `helpdesk` | `80` | FreeScout is the super lightweight and powerful free open source help desk and shared inbox written in PHP (Laravel framework). |
| [`freshrss`](./freshrss/README.md) | `RSS` | `80` | A free, self-hostable feed aggregator. |
| [`freshrss-with-mariadb`](./freshrss-with-mariadb/README.md) | `RSS` | `80` | A free, self-hostable feed aggregator. |
| [`freshrss-with-mysql`](./freshrss-with-mysql/README.md) | `RSS` | `80` | A free, self-hostable feed aggregator. |
| [`freshrss-with-postgresql`](./freshrss-with-postgresql/README.md) | `RSS` | `80` | A free, self-hostable feed aggregator. |
| [`garage`](./garage/README.md) | `storage` | `3900` | Garage is an S3-compatible distributed object storage service designed for self-hosting. |
| [`getoutline`](./getoutline/README.md) | `productivity` | `3000` | Your team’s knowledge base |
| [`ghost`](./ghost/README.md) | `cms` | `2368` | Ghost is a content management system (CMS) and blogging platform. |
| [`gitea`](./gitea/README.md) | `git` | `-` | Gitea is a self-hosted, lightweight Git service, offering version control, collaboration, and code hosting. |
| [`gitea-runner`](./gitea-runner/README.md) | `devtools` | `-` | Gitea Actions runner for docker |
| [`gitea-with-mariadb`](./gitea-with-mariadb/README.md) | `git` | `-` | Gitea is a self-hosted, lightweight Git service, offering version control, collaboration, and code hosting. |
| [`gitea-with-mysql`](./gitea-with-mysql/README.md) | `git` | `-` | Gitea is a self-hosted, lightweight Git service, offering version control, collaboration, and code hosting. |
| [`gitea-with-postgresql`](./gitea-with-postgresql/README.md) | `git` | `-` | Gitea is a self-hosted, lightweight Git service, offering version control, collaboration, and code hosting. |
| [`github-runner`](./github-runner/README.md) | `devtools` | `-` | A GitHub Actions runner for Docker |
| [`gitlab`](./gitlab/README.md) | `git` | `80` | The all-in-one DevOps platform for seamless collaboration and continuous delivery. |
| [`glance`](./glance/README.md) | `productivity` | `8080` | A self-hosted dashboard that puts all your feeds in one place. |
| [`glances`](./glances/README.md) | `monitoring` | `61208` | An Eye on your system |
| [`glitchtip`](./glitchtip/README.md) | `monitoring` | `8000` | GlitchTip is a error tracking system. |
| [`glpi`](./glpi/README.md) | `helpdesk` | `80` | GLPI (Gestionnaire Libre de Parc Informatique) is a free, open-source IT Service Management (ITSM) platform used for IT asset management, helpdesk, and service desk operations. |
| [`goatcounter`](./goatcounter/README.md) | `analytics` | `8080` | Lightweight web analytics platform. |
| [`gotenberg`](./gotenberg/README.md) | `devtools` | `3000` | Gotenberg is a Docker-powered stateless API for PDF files. |
| [`gotify`](./gotify/README.md) | `messaging` | `80` | Gotify is an open-source self-hosted notification server. |
| [`gowa`](./gowa/README.md) | `messaging` | `3000` | Golang WhatsApp - Built with Go for efficient memory use |
| [`grafana`](./grafana/README.md) | `monitoring` | `3000` | Grafana is the open source analytics & monitoring solution for every database. |
| [`grafana-with-postgresql`](./grafana-with-postgresql/README.md) | `monitoring` | `3000` | Grafana is the open source analytics & monitoring solution for every database. |
| [`gramps-web`](./gramps-web/README.md) | `family` | `5000` | Open Source Online Genealogy System. |
| [`grimmory`](./grimmory/README.md) | `other` | `80` | Grimmory is a self-hosted application for managing your entire book collection in one place. Organize, read, annotate, sync across devices, and share without relying on third-party services. |
| [`grist`](./grist/README.md) | `productivity` | `8484` | Grist is a modern relational spreadsheet. It combines the flexibility of a spreadsheet with the robustness of a database. |
| [`grocy`](./grocy/README.md) | `productivity` | `80` | Grocy is a web-based household management and grocery list application. |
| [`hatchet`](./hatchet/README.md) | `automation` | `80` | Hatchet allows you to run background tasks at scale with a high-throughput, low-latency computing service built on an open-source, fault-tolerant queue. |
| [`healthchecks`](./healthchecks/README.md) | `monitoring` | `8000` | Healthchecks is a cron job monitoring service. It listens for HTTP requests and email messages from your cron jobs and scheduled tasks. |
| [`heimdall`](./heimdall/README.md) | `productivity` | `80` | Heimdall is a dashboard for managing and organizing your server applications. |
| [`hermes`](./hermes/README.md) | `ai` | `8642` | Docker Compose setup for running the official Hermes agent gateway and built-in web dashboard (`nousresearch/hermes-agent:latest`). |
| [`hermes-agent`](./hermes-agent/README.md) | `ai` | `9119` | Hermes Agent - autonomous AI agent with persistent memory, scheduling, and built-in web dashboard. |
| [`hermes-agent-with-webui`](./hermes-agent-with-webui/README.md) | `ai` | `8787` | Hermes Agent - autonomous AI agent with persistent memory, scheduling, and a self-hosted web chat UI. |
| [`hermes_build`](./hermes_build/README.md) | `ai` | `—` | Docker Compose setup for building and running the Hermes agent gateway (`hermes-agent:local`) from `./source` using host networking. |
| [`heyform`](./heyform/README.md) | `productivity` | `9157` | Allows anyone to create engaging conversational forms for surveys, questionnaires, quizzes, and polls. No coding skills required. |
| [`hi-events`](./hi-events/README.md) | `productivity` | `80` | Open-source event management and ticketing platform. |
| [`homarr`](./homarr/README.md) | `productivity` | `7575` | Homarr is a self-hosted homepage for your services. |
| [`home-assistant`](./home-assistant/README.md) | `automation` | `8123` | Open source home automation that puts local control and privacy first. |
| [`homebox`](./homebox/README.md) | `productivity` | `7745` | Homebox is the inventory and organization system built for the Home User. |
| [`homepage`](./homepage/README.md) | `productivity` | `3000` | A modern, fully static, fast, secure fully proxied, highly customizable application dashboard |
| [`honcho`](./honcho/README.md) | `ai` | `8000` | Honcho is a developer tool to build personalized AI agents with production-ready memory, dialectic reasoning, and stateful dialogue. |
| [`hoppscotch`](./hoppscotch/README.md) | `devtools` | `80` | The Open Source API Development Platform |
| [`huly`](./huly/README.md) | `cms` | `80` | Open Source All-in-One Project Management Platform |
| [`imgcompress`](./imgcompress/README.md) | `media` | `5000` | Offline image compression, conversion, and AI background removal for Docker homelabs. |
| [`immich`](./immich/README.md) | `media` | `2283` | Self-hosted photo and video management solution. |
| [`infisical`](./infisical/README.md) | `security` | `8080` | Infisical is the open source secret management platform that developers use to centralize their application configuration and secrets like API keys and database credentials. |
| [`influxdb`](./influxdb/README.md) | `databases` | `8086` | Open source time series database for metrics, events, and analytics. |
| [`inngest`](./inngest/README.md) | `automation` | `8288` | Durable workflow engine for background jobs, queues and scheduled tasks. |
| [`invoice-ninja`](./invoice-ninja/README.md) | `finance` | `9000` | The leading open-source invoicing platform |
| [`it-tools`](./it-tools/README.md) | `devtools` | `80` | IT Tools is a self-hosted solution for managing various IT tasks. |
| [`jean`](./jean/README.md) | `development` | `3456` | Open-source desktop and server client for orchestrating AI coding agents. |
| [`jellyfin`](./jellyfin/README.md) | `media` | `8096` | Jellyfin is a media server for hosting and streaming your media collection. |
| [`jenkins`](./jenkins/README.md) | `ci` | `8080` | Jenkins is an open source automation server, Jenkins provides hundreds of plugins to support building, deploying and automating any project. |
| [`jitsi`](./jitsi/README.md) | `productivity` | `8000` | Self-hosted Jitsi Meet — open-source video conferencing platform |
| [`joomla-with-mariadb`](./joomla-with-mariadb/README.md) | `cms` | `80` | Joomla! is the mobile-ready and user-friendly way to build your website. Choose from thousands of features and designs. Joomla! is free and open source. |
| [`joplin`](./joplin/README.md) | `productivity` | `22300` | Self-hosted sync server for Joplin |
| [`jupyter-notebook-python`](./jupyter-notebook-python/README.md) | `devtools` | `8888` | Jupyter Notebook is an open-source web application that allows you to create and share documents that contain live code, equations, visualizations, and narrative text. |
| [`karakeep`](./karakeep/README.md) | `productivity` | `3000` | A self-hostable bookmark-everything app (links, notes and images) with AI-based automatic tagging and full text search |
| [`keycloak`](./keycloak/README.md) | `auth` | `8080` | Keycloak is an open-source Identity and Access Management tool. |
| [`keycloak-with-postgres`](./keycloak-with-postgres/README.md) | `auth` | `8080` | Keycloak is an open-source Identity and Access Management tool. |
| [`kimai`](./kimai/README.md) | `productivity` | `8001` | Open source time-tracking app. |
| [`kuzzle`](./kuzzle/README.md) | `backend` | `7512` | Kuzzle is a generic backend offering the basic building blocks common to every application. |
| [`labelstudio`](./labelstudio/README.md) | `ai` | `8080` | Label Studio is a multi-type data labeling and annotation tool with standardized output format |
| [`langflow`](./langflow/README.md) | `ai` | `7860` | Langflow is an open-source, Python-based, customizable framework for building AI applications. |
| [`langfuse`](./langfuse/README.md) | `ai` | `3000` | Langfuse is an open-source LLM engineering platform that helps teams collaboratively debug, analyze, and iterate on their LLM applications. |
| [`leantime`](./leantime/README.md) | `productivity` | `8080` | Leantime is a goals focused project management system for non-project managers. |
| [`librechat`](./librechat/README.md) | `ai` | `3080` | Self-hosted, powerful, and privacy-focused chat UI for multiple AI models |
| [`libreoffice`](./libreoffice/README.md) | `productivity` | `3000` | LibreOffice is a free and powerful office suite. |
| [`librespeed`](./librespeed/README.md) | `devtools` | `82` | Self-hosted lightweight Speed Test. |
| [`libretranslate`](./libretranslate/README.md) | `ai` | `5000` | Free and open-source machine translation API, entirely self-hosted. |
| [`lidarr`](./lidarr/README.md) | `media` | `8686` | Lidarr - a music collection manager for Usenet and BitTorrent users |
| [`limesurvey`](./limesurvey/README.md) | `productivity` | `80` | Simple, quick and anonymous online survey tool that's bursting with juicy insights. |
| [`linkding`](./linkding/README.md) | `RSS` | `9090` | A self-hosted bookmark manager designed to be minimal, fast, and easy to set up. |
| [`linkding-plus`](./linkding-plus/README.md) | `RSS` | `9090` | A self-hosted bookmark manager designed to be minimal, fast, and easy to set up. (Includes feature for archiving websites as HTML snapshots) |
| [`linkwarden`](./linkwarden/README.md) | `productivity` | `3000` | A self-hostable collaborative bookmark manager to collect, organize, and preserve web pages. |
| [`listmonk`](./listmonk/README.md) | `email` | `9000` | Self-hosted newsletter and mailing list manager |
| [`litellm`](./litellm/README.md) | `ai` | `4000` | Call all LLM APIs using the OpenAI format. Use Bedrock, Azure, OpenAI, Cohere, Anthropic, Ollama, Sagemaker, HuggingFace, Replicate, Groq (100+ LLMs) |
| [`litequeen`](./litequeen/README.md) | `database` | `8000` | Lite Queen is an open-source SQLite database management software that runs on your server. |
| [`livekit`](./livekit/README.md) | `messaging` | `7880` | Self-hosted real-time audio and video infrastructure |
| [`lobe-chat`](./lobe-chat/README.md) | `ai` | `3210` | LobeHub (formerly Lobe Chat) is an open-source AI chat and agent workspace for many model providers. |
| [`logto`](./logto/README.md) | `auth` | `3001` | A comprehensive identity solution covering both the front and backend, complete with pre-built infrastructure and enterprise-grade solutions. |
| [`lowcoder`](./lowcoder/README.md) | `productivity` | `3000` | Lowcoder (forked from OpenBlocks) is a self-hosted, open-source, low-code platform for building internal tools. |
| [`macos`](./macos/README.md) | `productivity` | `8006` | Run macOS in a containerized environment. |
| [`mage-ai`](./mage-ai/README.md) | `automation` | `6789` | Build, run, and manage data pipelines for integrating and transforming data. |
| [`mailpit`](./mailpit/README.md) | `email` | `8025` | Email & SMTP testing tool with API for developers |
| [`mariadb`](./mariadb/README.md) | `database` | `3306` | Docker Compose setup for [MariaDB](https://mariadb.org/) (`mariadb:12.3`), tuned for a 1 GB RAM / 2 CPU core footprint with its own `mariadb` Docker network. |
| [`marimo`](./marimo/README.md) | `devtools` | `8080` | An open-source reactive notebook for Python — reproducible, git-friendly, SQL built-in, executable as a script, and shareable as an app. |
| [`martin`](./martin/README.md) | `backend` | `3000` | Martin is a tile server able to generate and serve vector tiles on the fly from large PostGIS databases, PMTiles (local or remote), and MBTiles files, allowing multiple tile sources to be dynamically combined into one. |
| [`matrix-synapse-with-postgresql`](./matrix-synapse-with-postgresql/README.md) | `messaging` | `8008` | Chat securely with your family, friends, community, or build great apps with Matrix! |
| [`matrix-synapse-with-sqlite`](./matrix-synapse-with-sqlite/README.md) | `messaging` | `8008` | Chat securely with your family, friends, community, or build great apps with Matrix! |
| [`mattermost`](./mattermost/README.md) | `messaging` | `8065` | Mattermost is an open source, self-hosted Slack-alternative. |
| [`mautic5`](./mautic5/README.md) | `analytics` | `80` | Mautic v5 Open Source Marketing Automation |
| [`maybe`](./maybe/README.md) | `productivity` | `3000` | Maybe, the OS for your personal finances. |
| [`mcphub`](./mcphub/README.md) | `ai` | `3000` | MCPHub is a unified hub for centrally managing and dynamically orchestrating multiple MCP servers. |
| [`mealie`](./mealie/README.md) | `productivity` | `9000` | A recipe manager and meal planner. |
| [`mediawiki`](./mediawiki/README.md) | `cms` | `80` | MediaWiki is a collaboration and documentation platform brought to you by a vibrant community. |
| [`meilisearch`](./meilisearch/README.md) | `search` | `7700` | MeiliSearch is a powerful, fast, easy to use and deploy search engine. |
| [`memos`](./memos/README.md) | `productivity` | `5230` | An open-source, lightweight note-taking solution. The pain-less way to create your meaningful notes. Your Notes, Your Way. |
| [`metabase`](./metabase/README.md) | `analytics` | `3000` | Fast analytics with the friendly UX and integrated tooling to let your company explore data on their own. |
| [`metamcp`](./metamcp/README.md) | `mcp` | `12008` | MCP Aggregator, Orchestrator, Middleware, Gateway in one app |
| [`metube`](./metube/README.md) | `media` | `8081` | A web GUI for youtube-dl with playlist support. It enables you to effortlessly download videos from YouTube and dozens of other sites. |
| [`mindsdb`](./mindsdb/README.md) | `ai` | `47334` | MindsDB is the platform for building AI from enterprise data, enabling smarter organizations. |
| [`minecraft`](./minecraft/README.md) | `games` | `25565` | Minecraft Server that will automatically download selected version at startup. |
| [`miniflux`](./miniflux/README.md) | `RSS` | `8080` | Miniflux is a minimalist and opinionated feed reader. |
| [`minio`](./minio/README.md) | `storage` | `-` | MinIO is a high performance object storage server compatible with Amazon S3 APIs. |
| [`minio-community-edition`](./minio-community-edition/README.md) | `storage` | `-` | MinIO is a high performance object storage server compatible with Amazon S3 APIs. |
| [`mixpost`](./mixpost/README.md) | `analytics` | `80` | Mixpost is a robust and versatile social media management software, designed to streamline social media operations and enhance content marketing strategies. |
| [`mongodb`](./mongodb/README.md) | `database` | `27017` | Docker Compose setup for [MongoDB](https://www.mongodb.com/) (`mongo:4.4`), tuned for a 1 GB RAM / 2 CPU core footprint with authentication enabled and its own `mongodb` Docker network. |
| [`monica`](./monica/README.md) | `productivity` | `80` | Monica is an open-source personal relationship manager that helps you organize your social life. |
| [`moodle`](./moodle/README.md) | `cms` | `8080` | Moodle is the world’s most customisable and trusted eLearning solution that empowers educators to improve our world. |
| [`mosquitto`](./mosquitto/README.md) | `messaging` | `1883` | Mosquitto is lightweight and suitable for use on all devices, from low-power single-board computers to full servers. |
| [`n8n`](./n8n/README.md) | `automation` | `5678` | n8n is an extendable workflow automation tool. |
| [`n8n-with-postgres-and-worker`](./n8n-with-postgres-and-worker/README.md) | `automation` | `5678` | n8n is an extendable workflow automation tool with queue mode and workers. |
| [`n8n-with-postgres-worker-and-ai-assistant`](./n8n-with-postgres-worker-and-ai-assistant/README.md) | `automation` | `5678` | n8n with queue mode, workers, and n8n Assistant. |
| [`n8n-with-postgresql`](./n8n-with-postgresql/README.md) | `automation` | `5678` | n8n is an extendable workflow automation tool. |
| [`navidrome`](./navidrome/README.md) | `media` | `4533` | Standalone server, that allows you to browse and listen to your music collection using a web browser or any Subsonic-compatible client. |
| [`neon-ws-proxy`](./neon-ws-proxy/README.md) | `proxy` | `80` | The database you love, on a serverless platform designed to help you build reliable and scalable applications faster. |
| [`netbird`](./netbird/README.md) | `vpn` | `80` | Self-hosted NetBird control plane: management, signal, relay, STUN and the web dashboard for your WireGuard®-based overlay network. |
| [`netbird-client`](./netbird-client/README.md) | `vpn` | `-` | Connect your devices into a secure WireGuard®-based overlay network with SSO, MFA and granular access controls. |
| [`netbird-proxy`](./netbird-proxy/README.md) | `vpn` | `-` | NetBird reverse proxy. Expose services of your NetBird network to the internet, with automatic TLS certificates. |
| [`newapi`](./newapi/README.md) | `api` | `3000` | The next-generation LLM gateway and AI asset management system supports multiple languages. |
| [`newt-pangolin`](./newt-pangolin/README.md) | `proxy` | `-` | Pangolin tunnels your services to the internet so you can access anything from anywhere. |
| [`next-image-transformation`](./next-image-transformation/README.md) | `media` | `3000` | Drop-in replacement for Vercel's Nextjs image optimization service. |
| [`nextcloud`](./nextcloud/README.md) | `storage` | `80` | NextCloud is a self-hosted, open-source platform that provides file storage, collaboration, and communication tools for seamless data management. |
| [`nextcloud-with-mariadb`](./nextcloud-with-mariadb/README.md) | `storage` | `80` | NextCloud is a self-hosted, open-source platform that provides file storage, collaboration, and communication tools for seamless data management. |
| [`nextcloud-with-mysql`](./nextcloud-with-mysql/README.md) | `storage` | `80` | NextCloud is a self-hosted, open-source platform that provides file storage, collaboration, and communication tools for seamless data management. |
| [`nextcloud-with-postgres`](./nextcloud-with-postgres/README.md) | `storage` | `80` | NextCloud is a self-hosted, open-source platform that provides file storage, collaboration, and communication tools for seamless data management. |
| [`nexus`](./nexus/README.md) | `devtools` | `8081` | Open source Universal Repository Manager (x86_64 version, official), default credentials: admin/admin123 |
| [`nexus-arm`](./nexus-arm/README.md) | `devtools` | `8081` | Open source Universal Repository Manager (ARM version, community edition), default credentials: admin/admin123 |
| [`nitropage`](./nitropage/README.md) | `cms` | `3000` | Nitropage is an extensible, visual website builder, offering a growing library of versatile building blocks, focal-point image cropping and sovereign font management. |
| [`nitropage-with-postgresql`](./nitropage-with-postgresql/README.md) | `cms` | `3000` | Nitropage is an extensible, visual website builder, offering a growing library of versatile building blocks, focal-point image cropping and sovereign font management. |
| [`nocobase`](./nocobase/README.md) | `development` | `13000` | NocoBase is the most extensible AI-powered no-code/low-code platform. |
| [`nocodb`](./nocodb/README.md) | `productivity` | `8080` | NocoDB is an open source Airtable alternative. Turns any MySQL, PostgreSQL, SQL Server, SQLite & MariaDB into a smart-spreadsheet. |
| [`nodebb`](./nodebb/README.md) | `messaging` | `4567` | A next-generation discussion platform. |
| [`notifuse`](./notifuse/README.md) | `email` | `8080` | Self-hosted email marketing and automation platform with built-in cookieless web analytics. |
| [`ntfy`](./ntfy/README.md) | `messaging` | `80` | ntfy is a simple HTTP-based pub-sub notification service. It allows you to send notifications to your phone or desktop via scripts from any computer, and/or using a REST API. |
| [`observium`](./observium/README.md) | `monitoring` | `80` | Observium is a comprehensive network monitoring platform designed to deliver powerful monitoring capabilities, combined with an elegant and intuitive user interface. |
| [`obsidian`](./obsidian/README.md) | `productivity` | `3000` | Note-taking app with linking, organizing, and hundreds of plugins - runs in your browser via remote desktop |
| [`obsidian-livesync`](./obsidian-livesync/README.md) | `storage` | `5984` | Self-hosted sync backend for Obsidian LiveSync plugin using CouchDB |
| [`odoo`](./odoo/README.md) | `productivity` | `8069` | Odoo is a suite of open-source business apps that cover all your company needs. |
| [`ollama-with-open-webui`](./ollama-with-open-webui/README.md) | `ai` | `-` | Ollama with Open Web UI integrates AI model deployment with a user-friendly interface. |
| [`omniroute`](./omniroute/README.md) | `ai` | `20128` | Docker Compose setup for [OmniRoute](https://hub.docker.com/r/diegosouzapw/omniroute) (`diegosouzapw/omniroute:latest`), configured to connect to the shared `redis` container over the external `redis` Docker network. |
| [`once-campfire`](./once-campfire/README.md) | `messaging` | `80` | Super simple group chat, without a subscription. |
| [`onedev`](./onedev/README.md) | `git` | `6610` | Git server with CI/CD, kanban, and packages. Seamless integration. Unparalleled experience. |
| [`onetimesecret`](./onetimesecret/README.md) | `security` | `3000` | Share sensitive information securely with self-destructing links that are only viewable once. |
| [`open-archiver`](./open-archiver/README.md) | `email` | `3000` | A self-hosted, open-source email archiving solution with full-text search capability. |
| [`open-webui`](./open-webui/README.md) | `ai` | `8080` | User-friendly AI Interface (Supports Ollama, OpenAI API, ...) |
| [`openclaw`](./openclaw/README.md) | `ai` | `8080` | AI-powered coding assistant with multi-provider support and browser automation. |
| [`openobserve`](./openobserve/README.md) | `monitoring` | `5080` | Cloud-native observability platform for logs, metrics, traces, RUM, errors and session replays — a 140x cheaper alternative to Elasticsearch, Splunk and Datadog. |
| [`openpanel`](./openpanel/README.md) | `analytics` | `3000` | Open source alternative to Mixpanel and Plausible for product analytics |
| [`opensearch`](./opensearch/README.md) | `search` | `9200` | OpenSearch is an open-source search and analytics engine. |
| [`openviking`](./openviking/README.md) | `ai` | `1933` | Docker Compose setup for [OpenViking](https://github.com/volcengine/OpenViking) (`ghcr.io/volcengine/openviking:latest`), including the server, VikingBot, web console UI, and optional MCP gateway. |
| [`openwa`](./openwa/README.md) | `messaging` | `2785` | Free, open source, self-hosted WhatsApp API gateway with bundled dashboard. |
| [`openwa-with-postgresql-and-redis`](./openwa-with-postgresql-and-redis/README.md) | `messaging` | `2785` | Production OpenWA with PostgreSQL, Redis, and bundled dashboard. |
| [`openwebui`](./openwebui/README.md) | `ai` | `8080` | Docker Compose setup for [Open WebUI](https://docs.openwebui.com/) (`ghcr.io/open-webui/open-webui`), configured to connect to an OpenAI-compatible API endpoint with Ollama disabled. |
| [`opnform`](./opnform/README.md) | `productivity` | `80` | OpnForm is an open-source form builder that lets you create beautiful forms and share them anywhere. It's super fast, you don't need to know how to code |
| [`orangehrm`](./orangehrm/README.md) | `productivity` | `80` | OrangeHRM open source HR management software. |
| [`orbit`](./orbit/README.md) | `productivity` | `8080` | Self-hosted workspace for teams with tasks, docs, chat, and an MCP server for AI clients. |
| [`organizr`](./organizr/README.md) | `productivity` | `80` | Homelab Services Organizer |
| [`overseerr`](./overseerr/README.md) | `media` | `5055` | Seerr (formerly Overseerr) is a request management and media discovery tool for Jellyfin, Plex, and Emby. |
| [`owncloud`](./owncloud/README.md) | `storage` | `8080` | OwnCloud with Open Web UI integrates file management with a powerful, user-friendly interface. |
| [`pairdrop`](./pairdrop/README.md) | `productivity` | `3000` | Pairdrop is a self-hosted file sharing and collaboration platform, offering secure file sharing and collaboration capabilities for efficient teamwork. |
| [`palworld`](./palworld/README.md) | `games` | `-` | Docker Compose setup for Palworld. |
| [`paperless`](./paperless/README.md) | `productivity` | `8000` | Paperless-ngx is a community-supported open-source document management system that transforms your physical documents into a searchable online archive so you can keep, well, less paper. |
| [`passbolt`](./passbolt/README.md) | `auth` | `80` | Passbolt Community Edition (CE) API. The JSON API for the open source password manager for teams! |
| [`paymenter`](./paymenter/README.md) | `finance` | `80` | Open-Source Billing, Built for Hosting |
| [`peertube`](./peertube/README.md) | `media` | `9000` | Free, open-source and decentralized video platform. |
| [`penpot`](./penpot/README.md) | `productivity` | `8080` | Penpot is the first Open Source design and prototyping platform for product teams. |
| [`penpot-with-s3`](./penpot-with-s3/README.md) | `productivity` | `8080` | Penpot is the first Open Source design and prototyping platform for product teams. |
| [`peppermint`](./peppermint/README.md) | `productivity` | `3000` | Open source helpdesk solution designed to enhance the user experience for teams currently utilizing costly software alternatives |
| [`pgadmin`](./pgadmin/README.md) | `database` | `80` | pgAdmin is a web-based database management tool for administering your PostgreSQL databases through a user-friendly interface. |
| [`pgbackweb`](./pgbackweb/README.md) | `devtools` | `8085` | Effortless PostgreSQL backups with a user-friendly web interface! |
| [`phpmyadmin`](./phpmyadmin/README.md) | `database` | `80` | phpMyAdmin is a web-based database management tool for administering your MySQL and MariaDB databases through a user-friendly interface. |
| [`pi-hole`](./pi-hole/README.md) | `proxy` | `80` | Network-wide Ad Blocking |
| [`pingvinshare`](./pingvinshare/README.md) | `storage` | `3000` | A self-hosted file sharing platform that combines lightness and beauty, perfect for seamless and efficient file sharing. |
| [`pingvinshare-with-clamav`](./pingvinshare-with-clamav/README.md) | `storage` | `3000` | A self-hosted file sharing platform that combines lightness and beauty, perfect for seamless and efficient file sharing. |
| [`plane`](./plane/README.md) | `productivity` | `80` | The open source project management tool |
| [`plausible`](./plausible/README.md) | `analytics` | `8000` | "Plausible Analytics is a simple, open-source, lightweight (< 1 KB) and privacy-friendly web analytics alternative to Google Analytics." |
| [`plex`](./plex/README.md) | `media` | `32400` | Plex organizes video, music and photos from personal media libraries and streams them to smart TVs, streaming boxes and mobile devices. |
| [`plunk`](./plunk/README.md) | `email` | `3000` | Plunk, The Open-Source Email Platform for AWS |
| [`pocket-id`](./pocket-id/README.md) | `auth` | `1411` | A simple and secure OIDC provider with passkey authentication |
| [`pocket-id-with-postgresql`](./pocket-id-with-postgresql/README.md) | `auth` | `1411` | A simple and secure OIDC provider with passkey authentication |
| [`pocketbase`](./pocketbase/README.md) | `backend` | `8080` | Open Source backend for your next SaaS and Mobile app in 1 file |
| [`portabase`](./portabase/README.md) | `other` | `80` | Self-hosted database backup & monitoring platform |
| [`portainer`](./portainer/README.md) | `devtools` | `9000` | Portainer is a lightweight management UI for Docker |
| [`postgres`](./postgres/README.md) | `database` | `5432` | Docker Compose setup for [PostgreSQL](https://www.postgresql.org/) (`postgres:18.6`), tuned for a 1 GB RAM / 2 CPU core footprint with `pg_stat_statements` enabled and its own shared `postgres` Docker network. |
| [`posthog`](./posthog/README.md) | `analytics` | `-` | The single platform to analyze, test, observe, and deploy new features |
| [`postiz`](./postiz/README.md) | `analytics` | `5000` | Open source social media scheduling tool. |
| [`prefect`](./prefect/README.md) | `automation` | `4200` | Prefect is an orchestration and observability platform that empowers developers to build and scale workflows quickly. |
| [`privatebin`](./privatebin/README.md) | `security` | `8080` | PrivateBin is a minimalist, open source online pastebin where the server has zero knowledge of pasted data. |
| [`prowlarr`](./prowlarr/README.md) | `media` | `9696` | Prowlarr⁠ is a indexer manager/proxy built on the popular arr .net/reactjs base stack to integrate with your various PVR apps. |
| [`proxyscotch`](./proxyscotch/README.md) | `proxy` | `9159` | A simple proxy server created for https://hoppscotch.io - CORS proxy |
| [`pterodactyl-panel`](./pterodactyl-panel/README.md) | `media` | `80` | Pterodactyl is a free, open-source game server management panel |
| [`pterodactyl-with-wings`](./pterodactyl-with-wings/README.md) | `media` | `80` | Pterodactyl is a free, open-source game server management panel |
| [`pydio-cells`](./pydio-cells/README.md) | `storage` | `8080` | High-performance large file sharing, native no-code automation, and a collaboration-centric architecture that simplifies access control without compromising security or compliance. |
| [`qbit`](./qbit/README.md) | `media` | `8081` | Docker Compose setup for [qBittorrent with WebDAV](https://hub.docker.com/r/mhdzumair/qbittorrent-webdav) (`mhdzumair/qbittorrent-webdav:latest`) with persistent configuration and downloads directories. |
| [`qbittorrent`](./qbittorrent/README.md) | `media` | `8080` | The qBittorrent project aims to provide an open-source software alternative to μTorrent. |
| [`qdrant`](./qdrant/README.md) | `database` | `6333` | Qdrant is a vector similarity search engine that provides a production-ready service with a convenient API to store, search, and manage points (i.e. vectors) with an additional payload. |
| [`rabbitmq`](./rabbitmq/README.md) | `messaging` | `15672` | With tens of thousands of users, RabbitMQ is one of the most popular open source message brokers. |
| [`radarr`](./radarr/README.md) | `media` | `7878` | Radarr⁠ - A fork of Sonarr to work with movies à la Couchpotato. |
| [`rallly`](./rallly/README.md) | `productivity` | `3000` | Rallly is an open-source scheduling and collaboration tool designed to make organizing events and meetings easier. |
| [`reactive-resume`](./reactive-resume/README.md) | `productivity` | `3000` | A one-of-a-kind resume builder that keeps your privacy in mind. |
| [`readeck`](./readeck/README.md) | `productivity` | `8000` | Simple web application that lets you save the precious readable content of web pages you like and want to keep forever. |
| [`redis`](./redis/README.md) | `database` | `6379` | Docker Compose setup for [Redis](https://redis.io/) (`redis:latest`) with persistent storage, a health check, and its own shared `redis` Docker network. |
| [`redis-insight`](./redis-insight/README.md) | `database,observability,developer-tools` | `5540` | Redis Insight lets you do both GUI- and CLI-based interactions in a fully-featured desktop GUI client. |
| [`redlib`](./redlib/README.md) | `productivity` | `8080` | An alternative private front-end to Reddit, with its origins in Libreddit. |
| [`redmine`](./redmine/README.md) | `productivity` | `3000` | Redmine is a flexible project management web application. |
| [`rivet-engine`](./rivet-engine/README.md) | `development` | `6420` | Build and scale stateful workloads with long-lived processes |
| [`rocketchat`](./rocketchat/README.md) | `messaging` | `3000` | Self-hosted, secure and highly customizable open-source communication platform for organizations with sophisticated security and privacy concerns. |
| [`rustfs`](./rustfs/README.md) | `storage` | `-` | RustFS is a high-performance distributed storage system built with Rust, compatible with Amazon S3 APIs. |
| [`rybbit`](./rybbit/README.md) | `analytics` | `3002` | Open-source, privacy-first web analytics. |
| [`ryot`](./ryot/README.md) | `productivity` | `8000` | Roll your own tracker! Ryot is a self-hosted platform for tracking various aspects of life such as media consumption, fitness activities, and more. |
| [`satisfactory`](./satisfactory/README.md) | `games` | `-` | Satisfactory Dedicated Server for hosting your own Satisfactory game sessions. |
| [`seafile`](./seafile/README.md) | `storage` | `80` | Open source cloud storage system for file sync, share and document collaboration |
| [`searxng`](./searxng/README.md) | `search` | `8080` | SearXNG is a free internet metasearch engine which aggregates results from more than 70 search services. |
| [`seaweedfs`](./seaweedfs/README.md) | `storage` | `8333` | SeaweedFS is a simple and highly scalable distributed file system. Compatible with S3, with an admin web interface. |
| [`sequin`](./sequin/README.md) | `analytics` | `7376` | The fastest Postgres change data capture |
| [`sessy`](./sessy/README.md) | `monitoring` | `80` | Email observability platform for monitoring and analyzing email systems. |
| [`sftpgo`](./sftpgo/README.md) | `storage` | `8080` | SFTPGo is an event-driven SFTP, FTP/S, HTTP/S and WebDAV server. |
| [`shlink`](./shlink/README.md) | `productivity` | `8080` | The definitive self-hosted URL shortener |
| [`signoz`](./signoz/README.md) | `monitoring` | `8080` | An observability platform native to OpenTelemetry with logs, traces and metrics. |
| [`silverbullet`](./silverbullet/README.md) | `productivity` | `3000` | SilverBullet is a tool to develop, organize, and structure your personal knowledge and to make it universally accessible across all your devices. |
| [`simstudio`](./simstudio/README.md) | `ai` | `3000` | Open source platform for building and running AI agents. |
| [`siyuan`](./siyuan/README.md) | `documentation` | `6806` | A privacy-first, self-hosted, fully open source personal knowledge management software, written in typescript and golang. |
| [`slash`](./slash/README.md) | `productivity` | `5231` | An open source, self-hosted links shortener and sharing platform. |
| [`snapdrop`](./snapdrop/README.md) | `productivity` | `80` | A self-hosted file-sharing service for secure and convenient file transfers, whether on a local network or the internet. |
| [`snipe-it`](./snipe-it/README.md) | `productivity` | `80` | Snipe-IT is an open-source asset management platform built for IT departments. |
| [`soju`](./soju/README.md) | `communication` | `80` | A user-friendly IRC bouncer with a modern web interface |
| [`soketi`](./soketi/README.md) | `messaging` | `6001` | Soketi is your simple, fast, and resilient open-source WebSockets server. |
| [`soketi-app-manager`](./soketi-app-manager/README.md) | `devtools` | `8080` | Manage soketi websocket server and apps with ease. |
| [`sonarqube`](./sonarqube/README.md) | `productivity` | `-` | SonarQube is a self-managed, automatic code review tool that systematically helps you deliver Clean Code |
| [`sonarr`](./sonarr/README.md) | `media` | `8989` | Sonarr⁠ (formerly NZBdrone) is a PVR for usenet and bittorrent users. It can monitor multiple RSS feeds for new episodes of your favorite shows and will grab, sort and rename them. It can also be configured to automatically upgrade the quality of files already downloaded when a better quality format becomes available. |
| [`spacebot`](./spacebot/README.md) | `ai` | `19898` | An agentic AI system with specialized processes for thinking, working, and remembering. |
| [`sparkyfitness`](./sparkyfitness/README.md) | `health` | `80` | SparkyFitness is a comprehensive fitness tracking and management application designed to help users monitor their nutrition, exercise, and body measurements. It provides tools for daily progress tracking, goal setting, and insightful reports to support a healthy lifestyle. |
| [`stalwart`](./stalwart/README.md) | `Mail` | `8080` | Modern mail server platform |
| [`statusnook`](./statusnook/README.md) | `monitoring` | `8000` | Effortlessly deploy a status page and start monitoring endpoints in minutes |
| [`stirling-pdf`](./stirling-pdf/README.md) | `productivity` | `8080` | Stirling is a powerful web based PDF manipulation tool |
| [`strapi`](./strapi/README.md) | `backend` | `1337` | Open-source headless CMS to build powerful APIs with built-in content management. |
| [`stremio`](./stremio/README.md) | `media` | `11470` | Docker Compose setup for [Stremio Server](https://hub.docker.com/r/stremio/server) (`stremio/server:latest`) with persistent local state. |
| [`supabase`](./supabase/README.md) | `backend` | `8000` | The open source Firebase alternative. |
| [`superplane`](./superplane/README.md) | `automation` | `8000` | Open source factory for one-shot engineering |
| [`superset-with-postgresql`](./superset-with-postgresql/README.md) | `analytics` | `8088` | Modern data exploration and visualization platform (unofficial community docker image) |
| [`supertokens-with-mysql`](./supertokens-with-mysql/README.md) | `auth` | `3567` | An open-source authentication solution that simplifies the implementation of secure user authentication and session management for web and mobile applications. |
| [`supertokens-with-postgresql`](./supertokens-with-postgresql/README.md) | `auth` | `3567` | An open-source authentication solution that simplifies the implementation of secure user authentication and session management for web and mobile applications. |
| [`sure`](./sure/README.md) | `finance` | `3000` | An all-in-one personal finance platform. |
| [`swetrix`](./swetrix/README.md) | `analytics` | `80` | Privacy-friendly and cookieless European web analytics alternative to Google Analytics. |
| [`syncthing`](./syncthing/README.md) | `storage` | `8384` | Syncthing synchronizes files between two or more computers in real time. |
| [`tailscale-client`](./tailscale-client/README.md) | `networking` | `-` | Tailscale securely connects your devices over the internet using WireGuard. |
| [`teable`](./teable/README.md) | `productivity` | `3000` | Teable is a powerful visual interface built on relational databases (PostgreSQL). |
| [`termix`](./termix/README.md) | `developer-tools` | `8080` | All-in-One SSH & Remote Desktop management app. |
| [`terraria-server`](./terraria-server/README.md) | `games` | `7777` | Docker multi-arch Image for Terraria Server. |
| [`tolgee`](./tolgee/README.md) | `productivity` | `8080` | Tolgee is a localization management platform for developers and translators. |
| [`traccar`](./traccar/README.md) | `monitoring` | `8082` | Traccar is a free and open source modern GPS tracking system. |
| [`trailbase`](./trailbase/README.md) | `backend` | `4000` | A blazingly fast Rust/SQLite/Wasmtime app server with type-safe APIs |
| [`transmission`](./transmission/README.md) | `media` | `9091` | Fast, easy, and free BitTorrent client. |
| [`trigger`](./trigger/README.md) | `automation` | `3000` | The open source background jobs platform for developers |
| [`trilium`](./trilium/README.md) | `productivity` | `127` | Docker Compose setup for [TriliumNext Notes](https://github.com/TriliumNext/trilium) (`ghcr.io/triliumnext/trilium:latest`), bound to localhost for use behind a reverse proxy. |
| [`triliumnext`](./triliumnext/README.md) | `productivity` | `8080` | Build your personal knowledge base with TriliumNext Notes. |
| [`twenty`](./twenty/README.md) | `productivity` | `3000` | Twenty is a CRM designed to fit your unique business needs. |
| [`typesense`](./typesense/README.md) | `search` | `8108` | Cutting-edge, in-memory search engine for mere mortals. Knowledge of rocket science optional. |
| [`umami`](./umami/README.md) | `analytics` | `3000` | Umami is web analytics platform which provides insights into visitor behavior without compromising user privacy. |
| [`unleash-with-postgresql`](./unleash-with-postgresql/README.md) | `devtools` | `4242` | Open source feature flag management for enterprises. |
| [`unleash-without-database`](./unleash-without-database/README.md) | `devtools` | `4242` | Open source feature flag management for enterprises. |
| [`unstructured`](./unstructured/README.md) | `ai` | `8000` | Unstructured provides a platform and tools to ingest and process unstructured documents for Retrieval Augmented Generation (RAG) and model fine-tuning. |
| [`uptime-kuma`](./uptime-kuma/README.md) | `monitoring` | `3001` | Uptime Kuma is a monitoring tool for tracking the status and performance of your applications in real-time. |
| [`uptime-kuma-with-mariadb`](./uptime-kuma-with-mariadb/README.md) | `monitoring` | `3001` | Uptime Kuma is a monitoring tool for tracking the status and performance of your applications in real-time. |
| [`uptime-kuma-with-mysql`](./uptime-kuma-with-mysql/README.md) | `monitoring` | `3001` | Uptime Kuma is a monitoring tool for tracking the status and performance of your applications in real-time. |
| [`usesend`](./usesend/README.md) | `email` | `3000` | Usesend is an open-source alternative to Resend, Sendgrid, Mailgun and Postmark etc. |
| [`vault`](./vault/README.md) | `security` | `8200` | HashiCorp Vault securely stores and controls access to secrets. |
| [`vaultwarden`](./vaultwarden/README.md) | `auth` | `80` | Vaultwarden is a password manager that allows you to securely store and manage your passwords. |
| [`vert`](./vert/README.md) | `devtools` | `80` | The next-generation file converter. Open source, fully local and free forever. |
| [`vikunja`](./vikunja/README.md) | `productivity` | `3456` | The open-source, self-hostable to-do app. Organize everything, on all platforms. |
| [`vikunja-with-postgresql`](./vikunja-with-postgresql/README.md) | `productivity` | `3456` | The open-source, self-hostable to-do app. Organize everything, on all platforms. |
| [`vvveb`](./vvveb/README.md) | `cms` | `80` | Powerful and easy to use cms to build websites, blogs or ecommerce stores. |
| [`vvveb-with-mariadb`](./vvveb-with-mariadb/README.md) | `cms` | `80` | Powerful and easy to use cms to build websites, blogs or ecommerce stores. |
| [`vvveb-with-mysql`](./vvveb-with-mysql/README.md) | `cms` | `80` | Powerful and easy to use cms to build websites, blogs or ecommerce stores. |
| [`wakapi`](./wakapi/README.md) | `analytics` | `3000` | A minimalist, self-hosted WakaTime-compatible backend for coding statistics |
| [`weaviate`](./weaviate/README.md) | `ai` | `8080` | Weaviate is an open-source vector database that stores both objects and vectors, allowing for combining vector search with structured filtering. |
| [`web-check`](./web-check/README.md) | `monitoring` | `3000` | All-in-one OSINT tool for analysing any website |
| [`weblate`](./weblate/README.md) | `productivity` | `8080` | Weblate is a libre software web-based continuous localization system. |
| [`whoogle`](./whoogle/README.md) | `search` | `5000` | Whoogle is a self-hosted, privacy-focused search engine front-end for accessing Google search results without tracking and data collection. |
| [`wikijs`](./wikijs/README.md) | `cms` | `3000` | The most powerful and extensible open source Wiki software. |
| [`windmill`](./windmill/README.md) | `automation` | `8000` | Windmill is a developer platform to build production-grade multi-steps automations and internal apps. |
| [`windows`](./windows/README.md) | `productivity` | `8006` | Run Windows in a containerized environment. |
| [`wings`](./wings/README.md) | `devtools` | `8443` | The server control plane for Pterodactyl Panel. Written from the ground-up with security, speed, and stability in mind. |
| [`wireguard-easy`](./wireguard-easy/README.md) | `vpn` | `51821` | The easiest way to run WireGuard VPN + Web-based Admin UI. |
| [`wordpress-with-mariadb`](./wordpress-with-mariadb/README.md) | `cms` | `80` | WordPress is open source software you can use to create a beautiful website, blog, or app. |
| [`wordpress-with-mysql`](./wordpress-with-mysql/README.md) | `cms` | `80` | WordPress is open source software you can use to create a beautiful website, blog, or app. |
| [`wordpress-with-openlitespeed`](./wordpress-with-openlitespeed/README.md) | `cms` | `80` | WordPress served by OpenLiteSpeed, a high-performance web server with built-in LSPHP and HTTP/3. |
| [`wordpress-without-database`](./wordpress-without-database/README.md) | `cms` | `80` | WordPress is open source software you can use to create a beautiful website, blog, or app. |
| [`yamtrack`](./yamtrack/README.md) | `productivity` | `8000` | Yamtrack is a self hosted media tracker for movies, tv shows, anime, manga, video games and books. |
| [`yamtrack-with-postgresql`](./yamtrack-with-postgresql/README.md) | `productivity` | `8000` | Yamtrack is a self hosted media tracker for movies, tv shows, anime, manga, video games and books. |
| [`zammad`](./zammad/README.md) | `helpdesk` | `8080` | A web-based, open-source helpdesk and customer support platform. |
| [`zep`](./zep/README.md) | `ai` | `8000` | Zep enhances your AI agent's knowledge through continuous learning from user interactions, enabling personalized experiences and improved accuracy. |
| [`zero`](./zero/README.md) | `backend` | `4848` | Query-driven sync engine for TypeScript apps backed by Postgres. |
| [`zipline`](./zipline/README.md) | `media` | `3000` | A ShareX/file upload server that is easy to use, packed with features, and with an easy setup! |
