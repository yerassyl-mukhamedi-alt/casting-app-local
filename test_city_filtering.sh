#!/bin/bash

echo "Testing City Filtering with Real Database IDs"
echo "============================================"
echo ""

BASE_URL="http://94.131.82.54:15030/api"

# Test cities from database
declare -a cities=(
  "622aa3a8-8134-4243-9a3e-a1bc3b27eed7:Ташкент"
  "339b9c08-c1ec-4152-94fe-6e21b932a6f9:Андижан"
  "557ad9ec-fe4f-4449-92e0-52a1da90b147:Бухара"
  "6eaeb241-e953-4d67-8a83-5663c78f727e:Самарканд"
  "b0ecbb55-1e90-4143-a06a-800e1c3734f1:Наманган"
  "a84fdee2-c7f0-43df-a62f-d1ed12d79b18:Фергана"
)

echo "1. Testing services without city filter (should show all):"
curl -s "$BASE_URL/services?page=1&limit=5" | python3 -c "import sys,json; d=json.load(sys.stdin); print(f'Total services: {d.get(\"total\", 0)}')"

echo ""
echo "2. Testing with each city ID:"
for city_data in "${cities[@]}"; do
  IFS=':' read -r city_id city_name <<< "$city_data"
  echo ""
  echo "   Testing $city_name (ID: $city_id):"
  result=$(curl -s "$BASE_URL/services?cityId=$city_id&page=1&limit=10")
  count=$(echo "$result" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('total', 0))" 2>/dev/null || echo "0")
  echo "   → Found $count services"
done

echo ""
echo "3. Testing with serviceGroupId and cityId together:"
# Using a sample serviceGroupId
SERVICE_GROUP_ID="d840cb0c-b5d0-424a-8bb3-f296df472168"
CITY_ID="622aa3a8-8134-4243-9a3e-a1bc3b27eed7"
echo "   ServiceGroup: $SERVICE_GROUP_ID"
echo "   City: Ташкент ($CITY_ID)"
result=$(curl -s "$BASE_URL/services?serviceGroupId=$SERVICE_GROUP_ID&cityId=$CITY_ID&page=1&limit=10")
count=$(echo "$result" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('total', 0))" 2>/dev/null || echo "0")
echo "   → Found $count services"

echo ""
echo "✅ City filtering test complete!"
echo ""
echo "Note: The API now uses only cityId parameter (no regionId needed)"