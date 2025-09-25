#!/bin/bash

echo "Testing City Dropdown Functionality"
echo "===================================="
echo ""

BASE_URL="http://94.131.82.54:15030/api"

# Test getting services with a serviceGroupId and cityId
SERVICE_GROUP_ID="d840cb0c-b5d0-424a-8bb3-f296df472168"

echo "1. Testing service group without city filter:"
echo "   serviceGroupId: $SERVICE_GROUP_ID"
curl -s "$BASE_URL/services?serviceGroupId=$SERVICE_GROUP_ID&page=1&limit=10" | python3 -c "import sys,json; d=json.load(sys.stdin); print(f'   Total services: {d.get(\"total\", 0)}')"

echo ""
echo "2. Testing service group WITH city filter (Ташкент):"
CITY_ID="622aa3a8-8134-4243-9a3e-a1bc3b27eed7"
echo "   serviceGroupId: $SERVICE_GROUP_ID"
echo "   cityId: $CITY_ID"
curl -s "$BASE_URL/services?serviceGroupId=$SERVICE_GROUP_ID&cityId=$CITY_ID&page=1&limit=10" | python3 -c "import sys,json; d=json.load(sys.stdin); print(f'   Total services: {d.get(\"total\", 0)}')"

echo ""
echo "3. Testing service group WITH city filter (Самарканд):"
CITY_ID="6eaeb241-e953-4d67-8a83-5663c78f727e"
echo "   serviceGroupId: $SERVICE_GROUP_ID"
echo "   cityId: $CITY_ID"
curl -s "$BASE_URL/services?serviceGroupId=$SERVICE_GROUP_ID&cityId=$CITY_ID&page=1&limit=10" | python3 -c "import sys,json; d=json.load(sys.stdin); print(f'   Total services: {d.get(\"total\", 0)}')"

echo ""
echo "4. Testing ALL cities with different service groups:"
# Get all service groups
echo "   Fetching service groups..."
SERVICE_GROUPS=$(curl -s "$BASE_URL/servicegroups" | python3 -c "
import sys, json
try:
    data = json.load(sys.stdin)
    if isinstance(data, list):
        for item in data[:3]:  # First 3 groups
            print(f\"{item.get('id', '')}|{item.get('name', 'Unknown')}\")
except:
    pass
" 2>/dev/null)

if [ ! -z "$SERVICE_GROUPS" ]; then
    while IFS='|' read -r group_id group_name; do
        if [ ! -z "$group_id" ]; then
            echo ""
            echo "   Service Group: $group_name"
            echo "   ID: $group_id"
            result=$(curl -s "$BASE_URL/services?serviceGroupId=$group_id&page=1&limit=5")
            count=$(echo "$result" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('total', 0))" 2>/dev/null || echo "0")
            echo "   → Total services: $count"
        fi
    done <<< "$SERVICE_GROUPS"
fi

echo ""
echo "✅ City dropdown test complete!"