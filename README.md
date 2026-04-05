# 🛡️ Securitronics Video Intelligence (Agenticam)
### Real-time security video intelligence system for proactive monitoring and crime prevention.

Agenticam is an advanced drone coordination and tracking system that combines swarm intelligence with enhanced object tracking capabilities.

## Features

- Drone Swarm Management
  - Multi-drone coordination
  - Formation control
  - Resilient communication
  - Device management

- Advanced Tracking
  - YOLO-based object detection and tracking
  - Real-time position monitoring
  - Movement pattern analysis
  - Zone-based monitoring

- System Intelligence
  - Mission planning
  - Resource tracking
  - Performance optimization
  - Security enhancement

## Installation

1. Clone the repository

2. Install dependencies:
```bash
# Install core dependencies
pip install -r requirements.txt

# Optional: Install development dependencies
# Note: Some tools like pytype have limited Windows compatibility
pip install -r requirements-dev.txt
```

## Platform Compatibility

### Windows
- Core functionality fully supported
- Some development tools have limited compatibility
  * pytype and certain build tools may require special handling
  * WSL2 recommended for development environment
  * Visual Studio Build Tools may be required

### Linux
- Full support for all development tools and dependencies
- Recommended for development environment
- Native support for all build tools

### macOS
- Core functionality supported
- GPU features require additional configuration
- Some development tools may require Homebrew

## Usage

```python
from agenticam import EnhancedAgenticamSystem

# Initialize system
system = EnhancedAgenticamSystem()

# Start system
system.start()
```

## CI/CD Pipeline

The project uses GitHub Actions for continuous integration and deployment.

### Continuous Integration

The CI pipeline runs on every push to main and pull requests:

- Builds Python package and frontend assets
- Runs Python tests with pytest
- Runs frontend tests with Jest
- Performs linting (black, isort, mypy for Python; ESLint for TypeScript)
- Builds Docker images
- Uploads test coverage reports

### Continuous Deployment

Deployment is triggered automatically when a new release is published:

- Builds and tags Docker images with release version
- Pushes images to GitHub Container Registry
- Deploys to production server (if configured)

### Required Secrets

For CI pipeline:
- `GITHUB_TOKEN` (automatically provided)

For CD pipeline (production deployment):
- `PROD_HOST` - Production server hostname
- `PROD_USERNAME` - SSH username
- `PROD_SSH_KEY` - SSH private key
- `WEATHER_API_KEY` - Weather service API key
- `TAK_SERVER_ADDRESS` - TAK server address
- `TAK_SERVER_PORT` - TAK server port
- `INFLUXDB_ADMIN_USER` - InfluxDB admin username
- `INFLUXDB_ADMIN_PASSWORD` - InfluxDB admin password
- `GRAFANA_ADMIN_PASSWORD` - Grafana admin password

### Docker Images

All services are containerized and available on GitHub Container Registry:

- `ghcr.io/[org]/ground-control`
- `ghcr.io/[org]/swarm-coordinator`
- `ghcr.io/[org]/video-processor`
- `ghcr.io/[org]/mission-planner`
- `ghcr.io/[org]/telemetry-processor`
- `ghcr.io/[org]/wintak-bridge`

### Local Development

For local development:

```bash
# Install dependencies
make install

# Run tests
make test

# Start services locally
make run

# Or with Docker
make docker-build
make docker-run
```

### Production Deployment

Production deployment is handled automatically by the CD pipeline. To deploy manually:

1. Set up environment variables in `.env`
2. Pull the latest images:
```bash
docker-compose pull
```
3. Start services:
```bash
docker-compose up -d
```

## Project Structure

```
Agenticam/
├── src/
│   ├── core/           # Core system components
│   ├── swarm/          # Swarm intelligence
│   ├── tracking/       # Object tracking
│   ├── network/        # Network communication
│   ├── visualization/  # UI and visualization
│   └── utils/          # Utility functions
├── tests/              # Unit tests
├── config/             # Configuration files
└── docs/              # Documentation
```

## License

MIT License
