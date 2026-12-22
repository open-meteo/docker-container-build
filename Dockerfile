FROM swift:6.4.4-jammy as build

ENV DEBIAN_FRONTEND=noninteractive
RUN <<-SHELL /bin/bash -eo pipefail
apt update && apt install -y wget gpg curl ca-certificates lsb-release
curl -fsSL https://raw.githubusercontent.com/patrick-zippenfenig/ecCodes-ubuntu/main/scripts/install.sh | sudo bash
echo "deb https://patrick-zippenfenig.github.io/ecCodes-ubuntu/ jammy main" > /etc/apt/sources.list.d/ecCodes-ubuntu.list
wget https://apache.jfrog.io/artifactory/arrow/ubuntu/apache-arrow-apt-source-latest-jammy.deb
apt install -y -V ./apache-arrow-apt-source-latest-jammy.deb
apt update && apt install -y libnetcdf-dev libeccodes-dev build-essential libparquet-glib-dev && rm -rf /var/lib/apt/lists/*
SHELL
