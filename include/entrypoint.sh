#!/bin/sh

echo "PostgreSQL Plugin - Distribution Image"
echo ""
echo "Available plugins:"
echo "  - postgres-orafce/VERSION_4_16_3"
echo ""
echo "Usage:"
echo "  1. Choose the plugin variant you need"
echo "  2. Copy it to your plugin directory"
echo ""
echo "Example:"
echo "  docker cp container:/plugins/postgres-orafce/VERSION_4_16_3 /usr/lib/postgres/plugin/VERSION_4_16_3"
echo ""