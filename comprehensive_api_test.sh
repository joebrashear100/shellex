#!/bin/bash

# Comprehensive API Authentication Investigation
# Testing token GR-01821: 1.li7emE8s9eCAHexBwAhytz1Uiqk=

echo "========================================="
echo "VersionOne API Authentication Investigation"
echo "========================================="
echo ""

API_URL="https://www16.v1host.com/Delta_Air_Lines/Member.mvc/AccessTokenClient?oidToken=Member%3A9909656&feat-nav=-m1"
TOKEN="1.li7emE8s9eCAHexBwAhytz1Uiqk="
BASE_URL="https://www16.v1host.com"

echo "New Token: GR-01821"
echo "Token Value: $TOKEN"
echo ""

# Test 1: Check what the endpoint returns without any auth
echo "========================================="
echo "Test 1: Baseline - No Authentication"
echo "========================================="
curl -v -X GET "$API_URL" 2>&1 | tail -20
echo ""

# Test 2: Bearer token
echo "========================================="
echo "Test 2: Bearer Token in Authorization Header"
echo "========================================="
curl -v -X GET "$API_URL" \
  -H "Authorization: Bearer $TOKEN" \
  2>&1 | tail -20
echo ""

# Test 3: VersionOne-specific auth header
echo "========================================="
echo "Test 3: Authorization header with 'AccessToken' scheme"
echo "========================================="
curl -v -X GET "$API_URL" \
  -H "Authorization: AccessToken $TOKEN" \
  2>&1 | tail -20
echo ""

# Test 4: Custom VersionOne headers
echo "========================================="
echo "Test 4: Custom V1 Headers"
echo "========================================="
curl -v -X GET "$API_URL" \
  -H "X-V1-Access-Token: $TOKEN" \
  -H "V1-Access-Token: $TOKEN" \
  2>&1 | tail -20
echo ""

# Test 5: POST request with token
echo "========================================="
echo "Test 5: POST Request with Token"
echo "========================================="
curl -v -X POST "$API_URL" \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  2>&1 | tail -20
echo ""

# Test 6: Check if it's an OAuth endpoint
echo "========================================="
echo "Test 6: OAuth Investigation"
echo "========================================="
echo "Testing potential OAuth endpoints..."
curl -v -X GET "https://www16.v1host.com/Delta_Air_Lines/.well-known/oauth-authorization-server" 2>&1 | grep -E "(HTTP|Location|WWW-Authenticate)" || echo "No OAuth discovery endpoint found"
echo ""

# Test 7: Check response headers for auth requirements
echo "========================================="
echo "Test 7: Response Headers Analysis"
echo "========================================="
curl -I -X GET "$API_URL" 2>&1 | grep -E "(HTTP|WWW-Authenticate|X-|Location|Set-Cookie)"
echo ""

# Test 8: Try the base Member endpoint
echo "========================================="
echo "Test 8: Base Member Endpoint"
echo "========================================="
curl -v -X GET "https://www16.v1host.com/Delta_Air_Lines/Member.mvc" \
  -H "Authorization: Bearer $TOKEN" \
  2>&1 | tail -20
echo ""

# Test 9: Try with session cookie approach
echo "========================================="
echo "Test 9: Session Cookie Test"
echo "========================================="
curl -v -c /tmp/cookies.txt -b /tmp/cookies.txt \
  -X GET "$API_URL" \
  -H "Authorization: Bearer $TOKEN" \
  2>&1 | tail -20
echo ""
echo "Cookies stored:"
cat /tmp/cookies.txt 2>/dev/null || echo "No cookies"
echo ""

# Test 10: Check the API documentation endpoint
echo "========================================="
echo "Test 10: API Documentation/Metadata"
echo "========================================="
curl -s -X GET "https://www16.v1host.com/Delta_Air_Lines/meta.v1" 2>&1 | head -50 || echo "No metadata endpoint"
echo ""

echo "========================================="
echo "Investigation Complete"
echo "========================================="
