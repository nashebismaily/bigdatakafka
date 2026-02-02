#!/bin/bash

cd ~/dsc650-infra/bellevue-bigdata/kafka || exit 1

mv docker-compose.yml docker-compose.yml.bak

cat << 'EOF' > docker-compose.yml
version: '2.1'
services:
  zookeeper:
    image: nasheb/zookeeper:1.0
    ports:
      - "2181:2181"
    restart: unless-stopped

  kafka:
    image: nasheb/kafka:1.0
    environment:
      KAFKA_OPTS: "-XX:-UseContainerSupport -Dcom.sun.management.jmxremote=false"
      KAFKA_ADVERTISED_HOST_NAME: kafka
      KAFKA_ZOOKEEPER_CONNECT: zookeeper:2181
    volumes:
      - /var/run/docker.sock:/var/run/docker.sock
    restart: unless-stopped
EOF

chmod 777 docker-compose.yml

echo "Kafka docker-compose.yml updated successfully. Backup saved as docker-compose.yml.bak"
