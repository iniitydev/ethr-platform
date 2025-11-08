# EthrPLATFORM - Production Deployment Framework

EthrPLATFORM is a comprehensive Docker-based deployment framework for ZITADEL, NetBird, and Nextcloud, designed for production use.

## 🚀 Features

- **ZITADEL Integration**: Centralized authentication and identity management
- **NetBird Management**: Zero-trust networking with built-in management server
- **Nextcloud Deployment**: File storage and user management with PostgreSQL backend
- **Production Ready**: Docker Compose setup with volume persistence and environment configuration

## 🏗️ Architecture

### Services Included

1. **ZITADEL**: Authentication server with PostgreSQL database
2. **NetBird Management**: Networking control plane with PostgreSQL database
3. **Nextcloud**: File storage and collaboration platform with PostgreSQL database
4. **PostgreSQL Databases**: Separate databases for each service for isolation

### Network Flow

- All services are containerized and connected via Docker network
- ZITADEL provides OIDC authentication for NetBird and Nextcloud
- NetBird management server uses ZITADEL for user authentication
- Nextcloud can be configured to use ZITADEL as an OIDC provider

## 🛠️ Quick Start

### Prerequisites

- Docker and Docker Compose
- Git

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/iniitydev/ethr-platform.git
   cd ethr-platform
   ```

2. **Configure environment**
   ```bash
   cp .env.example .env
   # Edit .env with your actual values
   ```

3. **Start services**
   ```bash
   docker-compose up -d
   ```

4. **Access services**
   - ZITADEL: http://localhost:8080
   - NetBird Management: http://localhost:8081
   - Nextcloud: http://localhost:8082

## 🔧 Configuration

### Environment Variables

See [`.env.example`](.env.example) for all required environment variables.

### Production Deployment

For production, update the following in `.env`:

```bash
DOMAIN=yourdomain.com
PROTOCOL=https
```

And update the Docker Compose file to use your domain and HTTPS.

### Service Integration

#### ZITADEL with NetBird

1. Access ZITADEL admin console at http://localhost:8080
2. Create a new application for NetBird management
3. Configure redirect URIs and CORS settings
4. Update NetBird management environment variables with ZITADEL issuer and keys URL

#### ZITADEL with Nextcloud

1. Install the "User OIDC" app in Nextcloud
2. Configure OIDC provider with ZITADEL details
3. Set up user provisioning and group synchronization

## 📊 Monitoring & Logs

### View Logs

```bash
docker-compose logs zitadel
docker-compose logs netbird-management
docker-compose logs nextcloud
```

### Health Checks

- ZITADEL: http://localhost:8080/healthz
- NetBird Management: http://localhost:8081/health
- Nextcloud: http://localhost:8082/status.php

## 🚢 Deployment

### Production Setup

1. **Set up reverse proxy** (e.g., Nginx or Traefik) for HTTPS termination
2. **Configure domain names** for each service
3. **Set up backups** for PostgreSQL databases
4. **Monitor resources** and scale as needed

### Docker Production Overrides

Create `docker-compose.prod.yml` for production-specific settings:

```yaml
version: '3.8'

services:
  zitadel:
    environment:
      - ZITADEL_EXTERNALDOMAIN=auth.yourdomain.com
      - ZITADEL_EXTERNALPORT=443

  netbird-management:
    environment:
      - NETBIRD_MANAGEMENT_AUTH_ISSUER=https://auth.yourdomain.com
      - NETBIRD_MANAGEMENT_AUTH_KEYS_URL=https://auth.yourdomain.com/oauth/v2/keys

  nextcloud:
    environment:
      - NEXTCLOUD_TRUSTED_DOMAINS=cloud.yourdomain.com
```

## 🤝 Contributing

1. Fork the repository
2. Create feature branch
3. Commit changes
4. Push to branch
5. Open Pull Request

## 📄 License

MIT License - see LICENSE file for details.

## 🆘 Support

- Create issues in GitHub repository
- Check individual service documentation:
  - [ZITADEL Docs](https://zitadel.com/docs)
  - [NetBird Docs](https://netbird.io/docs)
  - [Nextcloud Docs](https://nextcloud.com/docs)