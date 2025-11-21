#!/bin/bash
# download_packages.sh
# Script to download SAP Integration Suite packages

XML_FILE="packages.xml"
BASE_URL="https://998ea713trial.it-cpitrial05.cfapps.us10-001.hana.ondemand.com:443/api/v1/IntegrationPackages"
USER="ankitrtiwari7@gmail.com"
PASS="password here"
Token='Enter SAP BTP process integration access token here'

# Extract package IDs (child <d:Id> tags)
PACKAGE_IDS=$(grep -oP '(?<=<d:Id>).*?(?=</d:Id>)' "$XML_FILE")

mkdir -p SAP_integration_suite_packages

for ID in $PACKAGE_IDS; do
  echo "Downloading package: $ID"
  PACKAGE_URL="${BASE_URL}('${ID}')/\$value"
  curl -v -s -H "Authorization: Bearer ${Token}" -o "SAP_integration_suite_packages/${ID}.zip" "$PACKAGE_URL"
done

echo "All packages downloaded into ./SAP_integration_suite_packages/"
