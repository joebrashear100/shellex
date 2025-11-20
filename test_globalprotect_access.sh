#!/bin/bash

# GlobalProtect VPN Access Test Script
# This tests if you can reach GlobalProtect portals without installing the client

echo "========================================="
echo "GlobalProtect Access Test"
echo "========================================="
echo ""
echo "This script tests if GlobalProtect VPN portals are accessible"
echo "and what authentication requirements exist."
echo ""

# Common GlobalProtect portal patterns
PORTALS=(
    "vpn.delta.com"
    "globalprotect.delta.com"
    "gp.delta.com"
    "remote.delta.com"
    "sslvpn.delta.com"
)

echo "Testing common Delta Airlines GlobalProtect portal URLs..."
echo ""

for portal in "${PORTALS[@]}"; do
    echo "-------------------------------------------"
    echo "Testing: https://$portal"
    echo "-------------------------------------------"

    # Test basic connectivity
    if timeout 5 curl -s -I "https://$portal" > /dev/null 2>&1; then
        echo "✅ REACHABLE"

        # Get detailed info
        response=$(curl -s -I "https://$portal" 2>&1 | head -20)
        echo "$response" | grep -E "(HTTP|Server|Location|Set-Cookie|X-)" || echo "Basic connectivity works"

        # Check for GlobalProtect specific endpoints
        echo ""
        echo "Checking GlobalProtect endpoints:"

        # Portal gateway config
        if curl -s "https://$portal/ssl-vpn/login.esp" 2>&1 | grep -q "GlobalProtect"; then
            echo "  ✅ GlobalProtect portal detected (login.esp)"
        fi

        # Gateway config
        if curl -s "https://$portal/global-protect/getconfig.esp" 2>&1 | grep -q "gateways"; then
            echo "  ✅ Gateway config available"
        fi

    else
        echo "❌ NOT REACHABLE (timeout or refused)"
    fi
    echo ""
done

echo ""
echo "========================================="
echo "Custom Portal Test"
echo "========================================="
echo ""
echo "If you know your organization's GlobalProtect portal URL,"
echo "you can test it manually:"
echo ""
echo "Example:"
echo "  curl -I https://your-vpn-portal.company.com"
echo "  curl -s https://your-vpn-portal.company.com/ssl-vpn/login.esp"
echo ""

echo "========================================="
echo "Next Steps"
echo "========================================="
echo ""
echo "1. Ask Delta IT for the official GlobalProtect portal URL"
echo "2. Test that URL with this script or manually"
echo "3. If reachable, try installing openconnect:"
echo "   sudo apt-get install openconnect"
echo "   sudo openconnect --protocol=gp your-portal-url.com"
echo ""
echo "4. You'll likely need:"
echo "   - Your Delta username/password"
echo "   - MFA device (phone/token)"
echo "   - Possibly a client certificate"
echo ""

echo "========================================="
echo "Barriers You Might Encounter"
echo "========================================="
echo ""
echo "If connection fails, likely causes:"
echo ""
echo "1. Client Certificate Required"
echo "   - Error: 'SSL certificate required'"
echo "   - Solution: Export cert from work laptop"
echo ""
echo "2. Device Not Registered"
echo "   - Error: 'Device not authorized'"
echo "   - Solution: Contact IT to register device"
echo ""
echo "3. HIP Check Failed"
echo "   - Error: 'Host check failed'"
echo "   - Solution: May need corporate security software"
echo ""
echo "4. Domain Join Required"
echo "   - Error: 'Domain authentication required'"
echo "   - Solution: Usually no workaround for personal devices"
echo ""
echo "5. Personal Devices Blocked by Policy"
echo "   - Error: Various authentication errors"
echo "   - Solution: Use work laptop or request IP whitelist"
echo ""
