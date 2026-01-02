# TrackStudio Infrastructure

Deployment configurations and infrastructure as code for TrackStudio.

## Contents

- **systemd/** - Service definitions for production
- **nginx/** - Reverse proxy configurations
- **docker/** - Container configurations (if needed)
- **scripts/** - Deployment and maintenance scripts

## Deployment

```bash
# Deploy to production
./scripts/deploy.sh

# Setup systemd services (on production server)
sudo cp systemd/*.service /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable track-studio-orchestrator
sudo systemctl enable track-studio-webapp
sudo systemctl start track-studio-orchestrator
sudo systemctl start track-studio-webapp
```

## Monitoring

```bash
# Check service status
sudo systemctl status track-studio-orchestrator
sudo systemctl status track-studio-webapp

# View logs
journalctl -u track-studio-orchestrator -f
journalctl -u track-studio-webapp -f
```

## License

Copyright © 2026 Nlaak Studios. All rights reserved.
