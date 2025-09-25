#!/bin/bash

echo "Testing City Filtering Solution"
echo "================================"
echo ""

BASE_URL="http://94.131.82.54:15030/api"

echo "1. All services (no filter):"
curl -s "$BASE_URL/services?page=1&limit=10" | python3 -c "import sys,json; d=json.load(sys.stdin); print(f'Total: {d.get(\"total\", 0)} services')"

echo ""
echo "2. Services with serviceGroupId (as used by frontend):"
curl -s "$BASE_URL/services?serviceGroupId=test&page=1&limit=10" | python3 -c "import sys,json; d=json.load(sys.stdin); print(f'Total: {d.get(\"total\", 0)} services')"

echo ""
echo "3. With cityId=null (should return all):"
curl -s "$BASE_URL/services?cityId=&page=1&limit=10" | python3 -c "import sys,json; d=json.load(sys.stdin); print(f'Total: {d.get(\"total\", 0)} services')"

echo ""
echo "✅ Expected behavior:"
echo "   - When service list loads initially: Shows ALL services (no city filter)"
echo "   - Cities dropdown shows: Toshkent, Samarqand, etc."
echo "   - When user selects a city: Frontend will filter (once backend implements multi-language support)"
echo "   - When user selects 'All cities': Shows all services again"