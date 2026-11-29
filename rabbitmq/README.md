# Rabbitmq

With tens of thousands of users, RabbitMQ is one of the most popular open source message brokers.

- **Documentation**: https://www.rabbitmq.com/documentation.html
- **Category**: `messaging`
- **Tags**: message broker, message queue, message-oriented middleware, MOM, AMQP, MQTT, STOMP, messaging

## Getting Started

1. **Configure environment variables:**
   From the `apps/` root, run the setup script to generate `.env` with random keys:
   ```bash
   ./scripts/setup.sh rabbitmq
   ```
   Or on Windows PowerShell:
   ```powershell
   .\scripts\setup.ps1 rabbitmq
   ```

2. **Start the service:**
   ```bash
   cd rabbitmq
   docker compose up -d
   ```

## Services

| Service | Image | Ports |
| --- | --- | --- |
| `rabbitmq` | `rabbitmq:4-management` | `${PORT}:5672` |

## Environment Variables (`.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `PORT` | `5672` | Default: `5672`. |

## Useful Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose down
```
