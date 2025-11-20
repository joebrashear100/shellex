#!/bin/bash

# API Access Test for www16.v1host
# Token: 1.4mgG+ddV2oCxGhy/w9pNCuwZnso=
# Access Token Number: GR-01820

echo "========================================="
echo "Testing API Access to www16.v1host"
echo "========================================="
echo ""

API_URL="https://www16.v1host.com/Delta_Air_Lines/Member.mvc/AccessTokenClient?oidToken=Member%3A9909656&feat-nav=-m1"
TOKEN="1.4mgG+ddV2oCxGhy/w9pNCuwZnso="

echo "Endpoint: $API_URL"
echo "Token: $TOKEN"
echo ""
echo "Testing with Authorization header (Bearer token)..."
echo ""

# Test 1: Bearer token in Authorization header
echo "--- Test 1: Bearer Token ---"
curl -v -X GET "$API_URL" \
  -H "Authorization: Bearer $TOKEN" \
  -H "Accept: application/json" \
  2>&1

echo ""
echo ""
echo "--- Test 2: Access Token in Header ---"
curl -v -X GET "$API_URL" \
  -H "Access-Token: $TOKEN" \
  -H "Accept: application/json" \
  2>&1

echo ""
echo ""
echo "--- Test 3: Token as Query Parameter ---"
curl -v -X GET "${API_URL}&token=${TOKEN}" \
  -H "Accept: application/json" \
  2>&1

echo ""
echo "========================================="
echo "Test Complete"
echo "========================================="
