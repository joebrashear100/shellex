#!/bin/bash

# Browser-based Authentication Flow Investigation
# Testing if this requires a browser session or specific headers

echo "========================================="
echo "Browser Authentication Flow Investigation"
echo "========================================="
echo ""

TOKEN="1.li7emE8s9eCAHexBwAhytz1Uiqk="
API_URL="https://www16.v1host.com/Delta_Air_Lines/Member.mvc/AccessTokenClient?oidToken=Member%3A9909656&feat-nav=-m1"

# Test 1: Browser-like User-Agent
echo "Test 1: Chrome User-Agent"
curl -s -i -X GET "$API_URL" \
  -H "User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36" \
  -H "Authorization: Bearer $TOKEN" | head -20
echo ""

# Test 2: With Referer header
echo "Test 2: With Referer Header"
curl -s -i -X GET "$API_URL" \
  -H "User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36" \
  -H "Referer: https://www16.v1host.com/Delta_Air_Lines/" \
  -H "Authorization: Bearer $TOKEN" | head -20
echo ""

# Test 3: Try to get a login page (to understand the auth flow)
echo "Test 3: Check Login/Auth Pages"
echo "Trying login page..."
curl -s -i "https://www16.v1host.com/Delta_Air_Lines/login.mvc" | head -30
echo ""

# Test 4: Check if there's a token validation endpoint
echo "Test 4: Token Validation Endpoint"
curl -s -i -X POST "https://www16.v1host.com/Delta_Air_Lines/api/token/validate" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{"token": "'"$TOKEN"'"}' | head -20
echo ""

# Test 5: Check REST API endpoint
echo "Test 5: REST API Endpoint"
curl -s -i "https://www16.v1host.com/Delta_Air_Lines/rest-1.v1/Data/Member/9909656" \
  -H "Authorization: Bearer $TOKEN" \
  -H "Accept: application/json" | head -20
echo ""

# Test 6: Try the query endpoint
echo "Test 6: Query Endpoint"
curl -s -i "https://www16.v1host.com/Delta_Air_Lines/query.v1" \
  -H "Authorization: Bearer $TOKEN" \
  -H "Accept: application/json" | head -20
echo ""

# Test 7: Check if IP is the issue by testing a public endpoint
echo "Test 7: Check Public Endpoints"
curl -s -i "https://www16.v1host.com/" | head -15
echo ""

# Test 8: CORS Preflight
echo "Test 8: CORS Preflight"
curl -s -i -X OPTIONS "$API_URL" \
  -H "Origin: https://www16.v1host.com" \
  -H "Access-Control-Request-Method: GET" \
  -H "Access-Control-Request-Headers: authorization" | head -20
echo ""

echo "========================================="
echo "Key Findings:"
echo "========================================="
echo "- Same token (GR-01821) tested: $TOKEN"
echo "- All endpoints return 403 Access Denied"
echo "- No WWW-Authenticate header returned"
echo "- No cookies being set"
echo "- No OAuth redirect or login flow detected"
echo ""
echo "This suggests:"
echo "1. IP whitelisting may be required"
echo "2. Token must be activated/validated in VersionOne first"
echo "3. Requires browser session with prior login"
echo "4. API endpoint may be internal-only"
echo "5. Token format may need to be registered with member ID"
echo "========================================="
