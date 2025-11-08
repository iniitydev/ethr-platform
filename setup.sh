#!/bin/bash

# EthrPLATFORM Setup Script
# This script automates the initial setup of the EthrPLATFORM deployment

echo "🚀 Setting up EthrPLATFORM..."

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    echo "Docker is not installed. Please install Docker first."
    exit 1
fi

# Check if Docker Compose is installed
if ! command -v docker-compose &> /dev/null; then
    echo "Docker Compose is not installed. Please install Docker Compose first."
    exit 1
fi

# Create environment file from example
if [ ! -f .env ]; then
    cp .env.example .env
    echo "Please edit .env file with your actual values before continuing."
    exit 1
fi

# Generate machine key for ZITADEL
if [ ! -d machinekey ]; then
    mkdir machinekey
    echo "Generating machine key for ZITADEL..."
    # This should be done via ZITADEL init, but for simplicity, we create a placeholder
    echo '{"type": "serviceaccount", "keyId": "1", "key": "placeholder-key", "userId": "1"}' > machinekey/machinekey.json
    echo "Please replace the placeholder machine key with a real one from ZITADEL setup."
fi

# Start services
echo "Starting services with Docker Compose..."
docker-compose up -d

echo "✅ Setup complete!"
echo "Access services at:"
echo "- ZITADEL: http://localhost:8080"
echo "- NetBird Management: http://localhost:8081"
echo "- Nextcloud: http://localhost:8082"
echo ""
echo "Next steps:"
echo "1. Configure ZITADEL with initial setup"
echo "2. Set up NetBird management with ZITADEL integration"
echo "3. Configure Nextcloud to use ZITADEL for authentication"