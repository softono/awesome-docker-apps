# Minecraft

Minecraft Server that will automatically download selected version at startup.

- **Documentation**: https://github.com/itzg/docker-minecraft-server
- **Category**: `games`
- **Tags**: minecraft

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir minecraft && cd minecraft
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/minecraft/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/minecraft/.env.example
   ```

2. **Configure `.env`:**

   **Option A: Automated (Recommended)** — Download and run the setup script to create `.env` and automatically generate secure random values for any `generate_random_key:<type>|<length>` placeholders (`alnum`, `hex`, or `base64`):

   **Linux / macOS / Git Bash:**
   ```bash
   curl -fsSL -o setup.sh https://raw.githubusercontent.com/softono/awesome-docker-apps/main/scripts/setup.sh
   chmod +x setup.sh
   ./setup.sh
   ```

   **Windows (PowerShell):**
   ```powershell
   curl.exe -fsSL -o setup.ps1 https://raw.githubusercontent.com/softono/awesome-docker-apps/main/scripts/setup.ps1
   .\setup.ps1
   ```

   **Option B: Manual** — Copy `.env.example` to `.env` and replace any `generate_random_key:<type>|<length>` placeholders manually (for example using `openssl rand -hex 16`):
   ```bash
   cp .env.example .env
   ```

   Open `.env` and customize any domains, ports, or credentials as needed.

3. **Start the service:**
   ```bash
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `mc` | `itzg/minecraft-server:2026.11.0` | `${PORT}:25565` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `PORT` | `25565` | Default: `25565`. |
| `MINECRAFT_VERSION` | `latest` | Default: `latest`. |
| `MINECRAFT_TYPE` | `VANILLA` | Default: `VANILLA`. |
| `MINECRAFT_SERVER_NAME` | `Minecraft Server` | Default: `Minecraft Server`. |
| `MINECRAFT_MOTD` | `Minecraft Server powered by §aCoolify§r` | Default: `Minecraft Server powered by §aCoolify§r`. |
| `MINECRAFT_DIFFICULTY` | `normal` | Default: `normal`. |
| `MINECRAFT_MAX_PLAYERS` | `10` | Default: `10`. |
| `MINECRAFT_MAX_WORLD_SIZE` | `10000` | Default: `10000`. |
| `MINECRAFT_VIEW_DISTANCE` | `10` | Default: `10`. |
| `MINECRAFT_MAX_BUILD_HEIGHT` | `256` | Default: `256`. |
| `MINECRAFT_MAX_TICK_TIME` | `60000` | Default: `60000`. |
| `MINECRAFT_ALLOW_NETHER` | `true` | Default: `true`. |
| `MINECRAFT_ANNOUNCE_PLAYER_ACHIEVEMENTS` | `true` | Default: `true`. |
| `MINECRAFT_GENERATE_STRUCTURES` | `true` | Default: `true`. |
| `MINECRAFT_PVP` | `true` | Default: `true`. |
| `MINECRAFT_GAME_MODE` | `survival` | Default: `survival`. |
| `MINECRAFT_FORCE_GAMEMODE` | `false` | Default: `false`. |
| `MINECRAFT_HARDCORE` | `false` | Default: `false`. |
| `MINECRAFT_ENABLE_COMMAND_BLOCK` | `false` | Default: `false`. |
| `MINECRAFT_SPAWN_ANIMALS` | `true` | Default: `true`. |
| `MINECRAFT_SPAWN_MONSTERS` | `true` | Default: `true`. |
| `MINECRAFT_SPAWN_NPCS` | `true` | Default: `true`. |
| `MINECRAFT_SNOOPER_ENABLED` | `false` | Default: `false`. |
| `MINECRAFT_ONLINE_MODE` | `true` | Default: `true`. |
| `MINECRAFT_PLAYER_IDLE_TIMEOUT` | `0` | Default: `0`. |
| `MINECRAFT_INIT_MEMORY` | `256M` | Default: `256M`. |
| `MINECRAFT_MAX_MEMORY` | `1G` | Default: `1G`. |
| `MINECRAFT_GUI` | `false` | Default: `false`. |
| `MINECRAFT_ENABLE_AUTOPAUSE` | `false` | Default: `false`. |
| `SERVICE_PASSWORD_RCON` | `generate_random_key:alnum\|32` | Auto-generated 32-character password/secret. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
