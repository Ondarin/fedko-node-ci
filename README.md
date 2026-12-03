## CI-node-demo

Node.js app with PostgreSQL, Docker and GitHub Actions CI/CD.

### Run locally

    docker compose up -d --build
    docker compose logs app
    curl http://localhost:3000

### Build an image tagged with the commit hash

    docker build -t <your-name>/nodeapp:$(git rev-parse --short HEAD) .

### GitHub Secrets

| Secret | Value |
|---|---|
| `DOCKER_USERNAME` | Docker Hub username |
| `DOCKER_TOKEN` | Docker Hub personal access token |
| `EC2_HOST` | EC2 public IP |
| `EC2_USER` | `ubuntu` |
| `EC2_SSH_KEY_B64` | `.pem` key encoded with `base64 -w 0` |

Push and deploy steps are skipped while the secrets are missing. The EC2 security group needs ports 22 and 3000.
