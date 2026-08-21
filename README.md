# TheHive — Installation & Setup Guide

This guide explains how to install and run **TheHive** using Docker Compose.

The steps are intended for a Linux machine such as Ubuntu.

---

# 1. Update System

First, update the package list:

```bash
sudo apt update
```

Optional:

```bash
sudo apt upgrade -y
```

---

# 2. Install Docker

Install Docker:

```bash
sudo apt install -y docker.io
```

Check the installation:

```bash
docker --version
```

Start Docker:

```bash
sudo systemctl start docker
```

Enable Docker to start automatically:

```bash
sudo systemctl enable docker
```

Check Docker status:

```bash
sudo systemctl status docker
```

---

# 3. Install Docker Compose

Install Docker Compose:

```bash
sudo apt install -y docker-compose-plugin
```

Check the installation:

```bash
docker compose version
```

You should get a result similar to:

```text
Docker Compose version v2.x.x
```

> **Note:** The modern command is `docker compose` with a space.
>
> Older installations may use `docker-compose` with a hyphen.

---

# 4. Install Git

Git is required to clone the TheHive Docker repository.

```bash
sudo apt install -y git
```

Check Git:

```bash
git --version
```

---

# 5. Clone TheHive Docker Repository

Clone the repository:

```bash
git clone https://github.com/StrangeBeeCorp/TheHive-Docker.git
```

Move into the repository:

```bash
cd TheHive-Docker
```

Check the files:

```bash
ls
```

You should find Docker Compose configuration files such as:

```text
docker-compose.yml
```

Depending on the repository version, the exact file names and structure may be different.

---

# 6. Check the Docker Compose File

Before starting TheHive, check the Compose configuration:

```bash
ls *.yml
```

or:

```bash
ls *.yaml
```

You can inspect the Compose file with:

```bash
cat docker-compose.yml
```

If the repository provides a specific Compose file for your deployment, use that file as documented by the repository.

---

# 7. Start TheHive

From inside the TheHive Docker directory:

```bash
docker compose up -d
```

### What does `-d` mean?

`-d` runs the containers in the background.

Without `-d`:

```bash
docker compose up
```

The terminal will display the container logs continuously.

With `-d`:

```bash
docker compose up -d
```

The containers run in the background.

---

# 8. Check Running Containers

Run:

```bash
docker ps
```

You should see the containers used by your TheHive deployment.

For more detailed information:

```bash
docker compose ps
```

---

# 9. Check TheHive Logs

To view the logs:

```bash
docker compose logs
```

To follow the logs in real time:

```bash
docker compose logs -f
```

To view logs for a specific service:

```bash
docker compose logs -f thehive
```

> The service name can vary depending on the Compose file. Use `docker compose ps` to see the actual service names.

---

# 10. Access TheHive

TheHive commonly uses port:

```text
9000
```

Open your browser and go to:

```text
http://THEHIVE_IP:9000
```

Example:

```text
http://192.168.64.3:9000
```

If TheHive is running on your local machine:

```text
http://localhost:9000
```

---

# 11. Check Port 9000

You can verify that port `9000` is listening:

```bash
sudo ss -lntp | grep 9000
```

You can also test it with:

```bash
curl http://localhost:9000
```

---

# 12. Stop TheHive

To stop the containers:

```bash
docker compose stop
```

This stops the containers without removing them.

---

# 13. Stop and Remove Containers

To stop and remove the containers created by Compose:

```bash
docker compose down
```

> This does not mean you should delete your persistent data. The effect on data depends on how volumes are configured in your Compose setup.

---

# 14. Restart TheHive

Restart the containers:

```bash
docker compose restart
```

Or:

```bash
docker compose down
docker compose up -d
```

---

# 15. Start TheHive After Reboot

Docker can be configured to start automatically:

```bash
sudo systemctl enable docker
```

However, whether TheHive containers automatically start depends on the Compose configuration and container restart policies.

Check the Compose file for a restart policy such as:

```yaml
restart: unless-stopped
```

---

# 16. Create / Get TheHive API Key

After TheHive is running:

1. Open TheHive in your browser.
2. Log in with an administrator or appropriate user account.
3. Open the user/profile settings.
4. Create an API key.
5. Copy the API key.
6. Use the API key in your monitoring script.

Example:

```python
THEHIVE_CONFIG = {
    "url": "http://192.168.64.3:9000",
    "api_key": "YOUR_THEHIVE_API_KEY",
    "severity": 2,
    "tlp": 2
}
```

> The API key must belong to a user with the permissions required by your script, such as permission to create alerts or cases.

---

# 17. Configure Your Monitoring Script

After getting the TheHive IP and API key, configure:

```python
THEHIVE_CONFIG = {

    # TheHive server
    "url": "http://THEHIVE_IP:9000",

    # TheHive API key
    "api_key": "YOUR_THEHIVE_API_KEY",

    # Alert severity
    "severity": 2,

    # TLP level
    "tlp": 2
}
```

Replace:

```text
THEHIVE_IP
```

with the IP address of your TheHive server.

Replace:

```text
YOUR_THEHIVE_API_KEY
```

with your API key.

---

# 18. Useful Docker Commands

### Show containers

```bash
docker ps
```

### Show all containers

```bash
docker ps -a
```

### Show Compose services

```bash
docker compose ps
```

### View logs

```bash
docker compose logs
```

### Follow logs

```bash
docker compose logs -f
```

### Start

```bash
docker compose up -d
```

### Stop

```bash
docker compose stop
```

### Restart

```bash
docker compose restart
```

### Stop and remove containers

```bash
docker compose down
```

### Pull updated images

```bash
docker compose pull
```

---

# 19. Complete Installation

For a basic installation, the workflow is:

```bash
# Update
sudo apt update

# Install Docker
sudo apt install -y docker.io

# Start Docker
sudo systemctl enable --now docker

# Install Docker Compose
sudo apt install -y docker-compose-plugin

# Install Git
sudo apt install -y git

# Clone repository
git clone https://github.com/StrangeBeeCorp/TheHive-Docker.git

# Enter directory
cd TheHive-Docker

# Check Compose files
ls *.yml

# Start TheHive
docker compose up -d

# Check containers
docker compose ps

# Check logs
docker compose logs -f
```

Then open:

```text
http://THEHIVE_IP:9000
```

---

# 20. TheHive + Splunk SOC Architecture

A simple SOC lab can be configured like this:

```text
┌─────────────────────────────┐
│       Linux Endpoint        │
│                             │
│ /var/log/auth.log           │
│ /var/log/apache2/access.log │
└──────────────┬──────────────┘
               │
               │ Logs
               ▼
┌─────────────────────────────┐
│   Splunk Universal Forwarder│
└──────────────┬──────────────┘
               │
               │ TCP 9998
               ▼
┌─────────────────────────────┐
│      Splunk Enterprise      │
│                             │
│ Search / Index / Detection  │
└──────────────┬──────────────┘
               │
               │ API
               ▼
┌─────────────────────────────┐
│           TheHive           │
│                             │
│ Alerts / Cases / IR         │
└─────────────────────────────┘
```

---

# 21. Troubleshooting

## Docker is not running

Check:

```bash
sudo systemctl status docker
```

Start it:

```bash
sudo systemctl start docker
```

---

## `docker compose` is not available

Check:

```bash
docker compose version
```

If unavailable, verify that the Compose plugin is installed:

```bash
sudo apt install -y docker-compose-plugin
```

---

## TheHive is not accessible

Check containers:

```bash
docker compose ps
```

Check logs:

```bash
docker compose logs -f
```

Check port:

```bash
sudo ss -lntp | grep 9000
```

---

## Cannot connect from another machine

Check the firewall:

```bash
sudo ufw status
```

If appropriate for your lab environment, allow port `9000`:

```bash
sudo ufw allow 9000/tcp
```

Then test from another machine:

```bash
curl http://THEHIVE_IP:9000
```

---

# 22. Quick Checklist

Before connecting your monitoring script to TheHive:

* [ ] Docker is installed.
* [ ] Docker is running.
* [ ] Docker Compose is installed.
* [ ] Git is installed.
* [ ] TheHive Docker repository is cloned.
* [ ] Correct Compose file is available.
* [ ] TheHive containers are running.
* [ ] Port `9000` is accessible.
* [ ] TheHive Web interface opens successfully.
* [ ] TheHive API key has been created.
* [ ] The API user has the required permissions.
* [ ] TheHive IP is configured in the monitoring script.
* [ ] TheHive API key is configured in the monitoring script.
