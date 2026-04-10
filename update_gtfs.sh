#!/bin/bash
# Download latest GTFS data from Renfe Open Data
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
GTFS_DIR="$SCRIPT_DIR/gtfs"

echo "📥 Downloading Renfe GTFS data..."

# AVE, Larga Distancia, Media Distancia
mkdir -p "$GTFS_DIR"
curl -sL "https://ssl.renfe.com/gtransit/Fichero_AV_LD/google_transit.zip" -o "$GTFS_DIR/ave_ld.zip"
echo "✅ Downloaded AVE/LD/MD data"

# Extract
mkdir -p "$GTFS_DIR/ave_ld"
unzip -o "$GTFS_DIR/ave_ld.zip" -d "$GTFS_DIR/ave_ld" > /dev/null
echo "✅ Extracted to $GTFS_DIR/ave_ld/"

# Cercanías (optional)
# curl -sL "https://ssl.renfe.com/gtransit/Fichero_CER/google_transit.zip" -o "$GTFS_DIR/cercanias.zip"
# mkdir -p "$GTFS_DIR/cercanias"
# unzip -o "$GTFS_DIR/cercanias.zip" -d "$GTFS_DIR/cercanias" > /dev/null
# echo "✅ Extracted Cercanías data"

# Stats
echo ""
echo "📊 GTFS Stats:"
echo "  Stations: $(wc -l < "$GTFS_DIR/ave_ld/stops.txt")"
echo "  Routes:   $(wc -l < "$GTFS_DIR/ave_ld/routes.txt")"
echo "  Trips:    $(wc -l < "$GTFS_DIR/ave_ld/trips.txt")"
echo "  Times:    $(wc -l < "$GTFS_DIR/ave_ld/stop_times.txt")"
echo ""
echo "🎉 Done! GTFS data is up to date."
