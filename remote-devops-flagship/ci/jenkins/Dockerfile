# 1. Start from the official Long-Term Support (LTS) Jenkins image running Java 17
FROM jenkins/jenkins:lts-jdk17

# 2. Switch to 'root' user because the default 'jenkins' user doesn't have permission to install Linux packages
USER root

# 3. Update apt package list, install Docker CLI (docker.io), Git, and curl (-y = auto-confirm "yes")
#    Then clean up apt cache (/var/lib/apt/lists/*) in the SAME layer to keep the final image size small
RUN apt-get update && \
    apt-get install -y docker.io git curl && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# 4. Sanity check during 'docker build' to prove the Docker CLI installed properly
RUN docker --version

# 5. Keep running as root (Note: usually required here so Jenkins can access the mounted /var/run/docker.sock)
USER root
