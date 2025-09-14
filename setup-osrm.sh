#!/bin/bash
set -e

OSM_PBF_URL="https://download.geofabrik.de/asia/india/northern-zone-latest.osm.pbf"
OSM_PBF_FILE="northern-zone-latest.osm.pbf"
OSRM_PROFILE="car"
DATA_DIR="./data"

mkdir -p "$DATA_DIR"
cd "$DATA_DIR"

echo "Downloading OSM extract..."
curl -O "$OSM_PBF_URL"

echo "Extracting OSM data with OSRM profile '$OSRM_PROFILE'..."
docker run --rm -v "$PWD":/data osrm/osrm-backend osrm-extract -p /opt/$OSRM_PROFILE.lua /data/$OSM_PBF_FILE

echo "Partitioning data..."
docker run --rm -v "$PWD":/data osrm/osrm-backend osrm-partition /data/northern-zone-latest.osrm

echo "Customizing data..."
docker run --rm -v "$PWD":/data osrm/osrm-backend osrm-customize /data/northern-zone-latest.osrm

echo "OSRM data ready! You can now run: docker-compose up"
