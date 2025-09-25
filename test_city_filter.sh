#!/bin/bash

# Test city filtering with different cityId values

echo "Testing service retrieval with different city filters..."
echo ""

BASE_URL="http://94.131.82.54:15030/api"
TOKEN="eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjVhOGIzM2I5LTI1YzMtNDZlZC1iZDcwLWJhMzBhYTBmMzM0NSIsImVtYWlsIjoiZXJhc3lscDIzQGdtYWlsLmNvbSIsInJvbGUiOiJBRE1JTiIsImNvdW50cnkiOiJVWiIsInBob25lTnVtYmVyIjoiKzk5ODkwMTIzNDU2OSIsImlhdCI6MTc1Nzc2NDUzNCwiZXhwIjoxNzYwMzU2NTM0fQ._Dw1l2rlJQXQs5yZoNvlsXcWdBLzBPdC-MGo7OgOmS0"

echo "1. Testing without cityId filter (should return all services):"
curl -s -H "Authorization: Bearer $TOKEN" \
  "$BASE_URL/services?serviceGroupId=test&page=1&limit=5" | \
  python3 -c "import sys, json; data = json.load(sys.stdin); print(f\"Total services: {data.get('total', 0)}\")" 2>/dev/null || echo "No services data"

echo ""
echo "2. Testing with cityId=1 (Toshkent):"
curl -s -H "Authorization: Bearer $TOKEN" \
  "$BASE_URL/services?serviceGroupId=test&cityId=1&page=1&limit=5" | \
  python3 -c "import sys, json; data = json.load(sys.stdin); print(f\"Total services: {data.get('total', 0)}\")" 2>/dev/null || echo "No services data"

echo ""
echo "3. Testing with regionId=1 (Toshkent as region):"
curl -s -H "Authorization: Bearer $TOKEN" \
  "$BASE_URL/services?serviceGroupId=test&regionId=1&page=1&limit=5" | \
  python3 -c "import sys, json; data = json.load(sys.stdin); print(f\"Total services: {data.get('total', 0)}\")" 2>/dev/null || echo "No services data"

echo ""
echo "4. Testing with both cityId and regionId:"
curl -s -H "Authorization: Bearer $TOKEN" \
  "$BASE_URL/services?serviceGroupId=test&cityId=1&regionId=1&page=1&limit=5" | \
  python3 -c "import sys, json; data = json.load(sys.stdin); print(f\"Total services: {data.get('total', 0)}\")" 2>/dev/null || echo "No services data"

echo ""
echo "5. Getting full response for debugging:"
curl -s -H "Authorization: Bearer $TOKEN" \
  "$BASE_URL/services?page=1&limit=2" | python3 -m json.tool 2>/dev/null | head -50 || echo "Failed to get response"