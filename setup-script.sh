#!/bin/bash
set -e

echo "Waiting for Trino to be ready..."
until curl -f http://trino:8080/v1/info > /dev/null 2>&1; do
  echo "Waiting for Trino..."
  sleep 20
done

echo "Trino is ready! Setting up sample data..."

# Execute the SQL setup
trino --server http://trino:8080 --catalog hive --schema default --file /tmp/setup-data.sql

echo "Sample data setup complete!"
echo ""
echo "=== LAB SETUP SUMMARY ==="
echo "🔧 Trino UI: http://localhost:8080"
echo "📊 Metabase: http://localhost:3000"
echo "📦 MinIO Console: http://localhost:9001 (minioadmin/minioadmin)"
echo ""
echo "🐛 BUG REPRODUCTION:"
echo "1. Go to Metabase at http://localhost:3000"
echo "2. Set up admin account"
echo "3. Add Trino database connection:"
echo "   - Host: trino, Port: 8080"
echo "   - Database: hive"
echo "   - Username: admin (no password)"
echo "4. Try to sync database schema"
echo "5. You should see the issue with table discovery!"
