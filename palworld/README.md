# Palworld

Docker Compose setup for Palworld.

- **Category**: `games`

## Getting Started

Download only this app's `compose.yml` and `.env.example` without cloning the entire repository:

1. **Create a directory and download the files:**
   ```bash
   mkdir palworld && cd palworld
   curl -fsSL -o compose.yml https://raw.githubusercontent.com/softono/awesome-docker-apps/main/palworld/compose.yml
   curl -fsSL -o .env.example https://raw.githubusercontent.com/softono/awesome-docker-apps/main/palworld/.env.example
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
| `palworld` | `thijsvanloef/palworld-server-docker:v2.8.1` | `8211:8211/udp, 27015:27015/udp` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `TZ` | ``(empty)`` | Required configuration value (set before starting). |
| `PUID` | ``(empty)`` | Required configuration value (set before starting). |
| `PGID` | ``(empty)`` | Required configuration value (set before starting). |
| `MULTITHREADING` | ``(empty)`` | Required configuration value (set before starting). |
| `PLAYERS` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVER_NAME` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVER_DESCRIPTION` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVER_PASSWORD` | ``(empty)`` | Required configuration value (set before starting). |
| `ADMIN_PASSWORD` | `adminPassword` | Default: `adminPassword`. |
| `COMMUNITY` | ``(empty)`` | Required configuration value (set before starting). |
| `PUBLIC_IP` | ``(empty)`` | Optional configuration value. |
| `PUBLIC_PORT` | ``(empty)`` | Required configuration value (set before starting). |
| `PORT` | ``(empty)`` | Required configuration value (set before starting). |
| `QUERY_PORT` | ``(empty)`` | Required configuration value (set before starting). |
| `UPDATE_ON_BOOT` | ``(empty)`` | Required configuration value (set before starting). |
| `RCON_ENABLED` | ``(empty)`` | Required configuration value (set before starting). |
| `RCON_PORT` | ``(empty)`` | Required configuration value (set before starting). |
| `BACKUP_ENABLED` | ``(empty)`` | Required configuration value (set before starting). |
| `DELETE_OLD_BACKUPS` | ``(empty)`` | Required configuration value (set before starting). |
| `OLD_BACKUP_DAYS` | ``(empty)`` | Required configuration value (set before starting). |
| `BACKUP_CRON_EXPRESSION` | ``(empty)`` | Required configuration value (set before starting). |
| `AUTO_UPDATE_ENABLED` | ``(empty)`` | Required configuration value (set before starting). |
| `AUTO_UPDATE_CRON_EXPRESSION` | ``(empty)`` | Required configuration value (set before starting). |
| `AUTO_UPDATE_WARN_MINUTES` | ``(empty)`` | Required configuration value (set before starting). |
| `AUTO_REBOOT_ENABLED` | ``(empty)`` | Required configuration value (set before starting). |
| `AUTO_REBOOT_EVEN_IF_PLAYERS_ONLINE` | ``(empty)`` | Required configuration value (set before starting). |
| `AUTO_REBOOT_WARN_MINUTES` | ``(empty)`` | Required configuration value (set before starting). |
| `AUTO_REBOOT_CRON_EXPRESSION` | ``(empty)`` | Required configuration value (set before starting). |
| `AUTO_PAUSE_ENABLED` | ``(empty)`` | Required configuration value (set before starting). |
| `AUTO_PAUSE_TIMEOUT_EST` | ``(empty)`` | Required configuration value (set before starting). |
| `AUTO_PAUSE_LOG` | ``(empty)`` | Required configuration value (set before starting). |
| `AUTO_PAUSE_DEBUG` | ``(empty)`` | Required configuration value (set before starting). |
| `ENABLE_PLAYER_LOGGING` | ``(empty)`` | Required configuration value (set before starting). |
| `PLAYER_LOGGING_POLL_PERIOD` | ``(empty)`` | Required configuration value (set before starting). |
| `DIFFICULTY` | ``(empty)`` | Required configuration value (set before starting). |
| `RANDOMIZER_TYPE` | ``(empty)`` | Optional configuration value. |
| `RANDOMIZER_SEED` | ``(empty)`` | Required configuration value (set before starting). |
| `DAYTIME_SPEEDRATE` | ``(empty)`` | Required configuration value (set before starting). |
| `NIGHTTIME_SPEEDRATE` | ``(empty)`` | Required configuration value (set before starting). |
| `EXP_RATE` | ``(empty)`` | Required configuration value (set before starting). |
| `PAL_CAPTURE_RATE` | ``(empty)`` | Required configuration value (set before starting). |
| `PAL_SPAWN_NUM_RATE` | ``(empty)`` | Required configuration value (set before starting). |
| `PAL_DAMAGE_RATE_ATTACK` | ``(empty)`` | Required configuration value (set before starting). |
| `PAL_DAMAGE_RATE_DEFENSE` | ``(empty)`` | Required configuration value (set before starting). |
| `PLAYER_DAMAGE_RATE_ATTACK` | ``(empty)`` | Required configuration value (set before starting). |
| `PLAYER_DAMAGE_RATE_DEFENSE` | ``(empty)`` | Required configuration value (set before starting). |
| `PLAYER_STOMACH_DECREASE_RATE` | ``(empty)`` | Required configuration value (set before starting). |
| `PLAYER_STAMINA_DECREASE_RATE` | ``(empty)`` | Required configuration value (set before starting). |
| `PLAYER_AUTO_HP_REGEN_RATE` | ``(empty)`` | Required configuration value (set before starting). |
| `PLAYER_AUTO_HP_REGEN_RATE_IN_SLEEP` | ``(empty)`` | Required configuration value (set before starting). |
| `PAL_STOMACH_DECREASE_RATE` | ``(empty)`` | Required configuration value (set before starting). |
| `PAL_STAMINA_DECREASE_RATE` | ``(empty)`` | Required configuration value (set before starting). |
| `PAL_AUTO_HP_REGEN_RATE` | ``(empty)`` | Required configuration value (set before starting). |
| `PAL_AUTO_HP_REGEN_RATE_IN_SLEEP` | ``(empty)`` | Required configuration value (set before starting). |
| `BUILD_OBJECT_HP_RATE` | ``(empty)`` | Required configuration value (set before starting). |
| `BUILD_OBJECT_DAMAGE_RATE` | ``(empty)`` | Required configuration value (set before starting). |
| `BUILD_OBJECT_DETERIORATION_DAMAGE_RATE` | ``(empty)`` | Required configuration value (set before starting). |
| `COLLECTION_DROP_RATE` | ``(empty)`` | Required configuration value (set before starting). |
| `COLLECTION_OBJECT_HP_RATE` | ``(empty)`` | Required configuration value (set before starting). |
| `COLLECTION_OBJECT_RESPAWN_SPEED_RATE` | ``(empty)`` | Required configuration value (set before starting). |
| `ENEMY_DROP_ITEM_RATE` | ``(empty)`` | Required configuration value (set before starting). |
| `DEATH_PENALTY` | ``(empty)`` | Required configuration value (set before starting). |
| `ENABLE_PLAYER_TO_PLAYER_DAMAGE` | ``(empty)`` | Required configuration value (set before starting). |
| `ENABLE_FRIENDLY_FIRE` | ``(empty)`` | Required configuration value (set before starting). |
| `ENABLE_INVADER_ENEMY` | ``(empty)`` | Required configuration value (set before starting). |
| `ACTIVE_UNKO` | ``(empty)`` | Required configuration value (set before starting). |
| `ENABLE_AIM_ASSIST_PAD` | ``(empty)`` | Required configuration value (set before starting). |
| `ENABLE_AIM_ASSIST_KEYBOARD` | ``(empty)`` | Required configuration value (set before starting). |
| `DROP_ITEM_MAX_NUM` | ``(empty)`` | Required configuration value (set before starting). |
| `DROP_ITEM_MAX_NUM_UNKO` | ``(empty)`` | Required configuration value (set before starting). |
| `BASE_CAMP_MAX_NUM` | ``(empty)`` | Required configuration value (set before starting). |
| `BASE_CAMP_WORKER_MAX_NUM` | ``(empty)`` | Required configuration value (set before starting). |
| `DROP_ITEM_ALIVE_MAX_HOURS` | ``(empty)`` | Required configuration value (set before starting). |
| `AUTO_RESET_GUILD_NO_ONLINE_PLAYERS` | ``(empty)`` | Required configuration value (set before starting). |
| `AUTO_RESET_GUILD_TIME_NO_ONLINE_PLAYERS` | ``(empty)`` | Required configuration value (set before starting). |
| `GUILD_PLAYER_MAX_NUM` | ``(empty)`` | Required configuration value (set before starting). |
| `BASE_CAMP_MAX_NUM_IN_GUILD` | ``(empty)`` | Required configuration value (set before starting). |
| `PAL_EGG_DEFAULT_HATCHING_TIME` | ``(empty)`` | Required configuration value (set before starting). |
| `WORK_SPEED_RATE` | ``(empty)`` | Required configuration value (set before starting). |
| `AUTO_SAVE_SPAN` | ``(empty)`` | Required configuration value (set before starting). |
| `IS_MULTIPLAY` | ``(empty)`` | Required configuration value (set before starting). |
| `IS_PVP` | ``(empty)`` | Required configuration value (set before starting). |
| `HARDCORE` | ``(empty)`` | Required configuration value (set before starting). |
| `PAL_LOST` | ``(empty)`` | Required configuration value (set before starting). |
| `CAN_PICKUP_OTHER_GUILD_DEATH_PENALTY_DROP` | ``(empty)`` | Required configuration value (set before starting). |
| `ENABLE_NON_LOGIN_PENALTY` | ``(empty)`` | Required configuration value (set before starting). |
| `ENABLE_FAST_TRAVEL` | ``(empty)`` | Required configuration value (set before starting). |
| `IS_START_LOCATION_SELECT_BY_MAP` | ``(empty)`` | Required configuration value (set before starting). |
| `EXIST_PLAYER_AFTER_LOGOUT` | ``(empty)`` | Required configuration value (set before starting). |
| `ENABLE_DEFENSE_OTHER_GUILD_PLAYER` | ``(empty)`` | Required configuration value (set before starting). |
| `INVISIBLE_OTHER_GUILD_BASE_CAMP_AREA_FX` | ``(empty)`` | Required configuration value (set before starting). |
| `BUILD_AREA_LIMIT` | ``(empty)`` | Required configuration value (set before starting). |
| `ITEM_WEIGHT_RATE` | ``(empty)`` | Required configuration value (set before starting). |
| `COOP_PLAYER_MAX_NUM` | ``(empty)`` | Required configuration value (set before starting). |
| `REGION` | ``(empty)`` | Optional configuration value. |
| `USEAUTH` | ``(empty)`` | Required configuration value (set before starting). |
| `BAN_LIST_URL` | ``(empty)`` | Required configuration value (set before starting). |
| `REST_API_ENABLED` | ``(empty)`` | Required configuration value (set before starting). |
| `REST_API_PORT` | ``(empty)`` | Required configuration value (set before starting). |
| `SHOW_PLAYER_LIST` | ``(empty)`` | Required configuration value (set before starting). |
| `ENABLE_PREDATOR_BOSS_PAL` | ``(empty)`` | Required configuration value (set before starting). |
| `MAX_BUILDING_LIMIT_NUM` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVER_REPLICATE_PAWN_CULL_DISTANCE` | ``(empty)`` | Required configuration value (set before starting). |
| `SERVER_REPLICATE_PAWN_CULL_DISTANCE_IN_BASE_CAMP` | ``(empty)`` | Required configuration value (set before starting). |
| `CROSSPLAY_PLATFORMS` | ``(empty)`` | Required configuration value (set before starting). |
| `USE_BACKUP_SAVE_DATA` | ``(empty)`` | Required configuration value (set before starting). |
| `USE_DEPOT_DOWNLOADER` | ``(empty)`` | Required configuration value (set before starting). |
| `INSTALL_BETA_INSIDER` | ``(empty)`` | Required configuration value (set before starting). |
| `ALLOW_GLOBAL_PALBOX_EXPORT` | ``(empty)`` | Required configuration value (set before starting). |
| `ALLOW_GLOBAL_PALBOX_IMPORT` | ``(empty)`` | Required configuration value (set before starting). |
| `EQUIPMENT_DURABILITY_DAMAGE_RATE` | ``(empty)`` | Required configuration value (set before starting). |
| `ITEM_CONTAINER_FORCE_MARK_DIRTY_INTERVAL` | ``(empty)`` | Required configuration value (set before starting). |
| `BOX64_DYNAREC_STRONGMEM` | ``(empty)`` | Optional configuration value. |
| `BOX64_DYNAREC_BIGBLOCK` | ``(empty)`` | Optional configuration value. |
| `BOX64_DYNAREC_SAFEFLAGS` | ``(empty)`` | Optional configuration value. |
| `BOX64_DYNAREC_FASTROUND` | ``(empty)`` | Optional configuration value. |
| `BOX64_DYNAREC_FASTNAN` | ``(empty)`` | Optional configuration value. |
| `BOX64_DYNAREC_X87DOUBLE` | ``(empty)`` | Optional configuration value. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
