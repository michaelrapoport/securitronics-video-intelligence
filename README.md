![securitronics-video-intelligence banner](assets/banner.png)

# securitronics-video-intelligence

**Infrastructure scaffolding, dependency manifests, and YOLOv8 weights for the Agenticam drone-swarm and video intelligence system.**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=flat-square)](LICENSE)
[![Python](https://img.shields.io/badge/Python-3.8%2B-3776ab?style=flat-square&logo=python&logoColor=white)](pyproject.toml)
[![React](https://img.shields.io/badge/React-18-61dafb?style=flat-square&logo=react&logoColor=black)](package.json)
[![Docker](https://img.shields.io/badge/Docker-Compose-2496ed?style=flat-square&logo=docker&logoColor=white)](docker-compose.yml)
[![Sponsor](https://img.shields.io/badge/Sponsor-Michael%20Rapoport-ea4aaa?style=flat-square&logo=github)](https://github.com/sponsors/michaelrapoport)

`securitronics-video-intelligence` defines the workspace configuration, multi-service container orchestration, Python/Qt6 and React/MUI dependency manifests, and pre-bundled `yolov8n.pt` object detection weights for the **Agenticam** security monitoring and drone coordination architecture.

> **Repository Snapshot Note:** This repository currently contains root-level build, environment, container, and solution scaffolding (`Dockerfile`, `docker-compose.yml`, `Makefile`, `pyproject.toml`, `requirements.txt`, `package.json`, `setup_project.py`, `yolov8n.pt`) plus a `.gitmodules` pointer for `src/frontend`. Application source directories (`src/`, `tests/`, `config/`) are not populated in the main tree.

## What Makes It Different

- **Multi-Service Container Topology (`docker-compose.yml`):** Defines dedicated services for `windows-interface`, `ground-control`, `swarm-coordinator`, GPU-enabled `video-processor` (RTSP/RTMP), `mission-planner`, `telemetry-processor`, and `wintak-bridge` alongside MongoDB, Redis, Kafka, and InfluxDB.
- **Pre-Bundled YOLOv8 Detection Weights (`yolov8n.pt`):** Ships Ultralytics YOLOv8n weights alongside `ultralytics`, `supervision`, `torch`, `torchvision`, `opencv-python`, and `anthropic` dependencies.
- **Hybrid Desktop + Web Tooling:** Targets both a PyQt6 desktop interface (`pyproject.toml`, `Agenticam.sln`) and a React 18 / Material UI TypeScript frontend (`package.json`, `tsconfig.json`, `.gitmodules`).

## Key Capabilities

- **Python & CV Stack Specification:** Pins `ultralytics==8.1.2`, `supervision==0.18.0`, `opencv-python==4.8.1.78`, `PyQt6==6.8.0`, `torch==2.2.0`, and `anthropic==0.7.0` in `requirements.txt`, with Windows-safe dev tooling split into `requirements-dev.txt`.
- **Multi-Stage Container Build (`Dockerfile`):** Combines Python 3.9, Poetry, and a Node 18 frontend build stage serving via Uvicorn on port `8000` with a `/health` check.
- **Automated Workspace Initialization (`setup_project.py`, `Makefile`):** Scaffolds `src/frontend/src/components`, `src/shared/testing`, `src/ai_models`, `scripts`, and `test_reports`, and exposes `make install`, `make test`, `make lint`, and `make docker-build` targets.

## Tech Stack

- **Python & Vision:** Python 3.8+, PyTorch 2.2, Ultralytics YOLOv8, Supervision, OpenCV, PyQt6, Anthropic SDK
- **Frontend Manifest:** React 18, TypeScript, Material UI (`@mui/material`), Emotion, Jest / Testing Library
- **Infrastructure & QA:** Docker, Docker Compose, Poetry, `pytest` / `pytest-qt`, `black`, `isort`, `mypy`, `flake8`, `.pre-commit-config.yaml`

## Quick Start

1. Clone the repository and initialize submodules if accessible:

   ```bash
   git clone --recurse-submodules https://github.com/michaelrapoport/securitronics-video-intelligence.git
   cd securitronics-video-intelligence
   ```

2. Create the expected directory scaffold and install Python dependencies:

   ```bash
   python setup_project.py
   pip install -r requirements.txt
   ```

3. Configure environment variables from `.env.template` before running Docker or service builds:

   ```bash
   cp .env.template .env
   ```

## Support

- **GitHub Sponsors:** https://github.com/sponsors/michaelrapoport
- **Buy Me a Coffee:** https://www.buymeacoffee.com/michaelrapoport
- **Ko-fi:** https://ko-fi.com/michaelrapoport
- **Crypto:**
  - **USDT:** `TRcCpEQnsUTQWg4axgpqmEkkh99uSP8rdC`
  - **FARTCOIN:** `CEA4ngqYSPNMSK381StNp13g6bioNCHBgATJzQYZNAAa`
  - **USDC:** `CEA4ngqYSPNMSK381StNp13g6bioNCHBgATJzQYZNAAa`
  - **ETC:** `0xdfd9ACEF59E0A7ed2F9911BdEEe59301Fae5e79c`

## Author & License

- **Author:** **Michael Rapoport** — michaelrapoport@gmail.com · https://github.com/michaelrapoport
- **License:** MIT License — see [LICENSE](LICENSE)
