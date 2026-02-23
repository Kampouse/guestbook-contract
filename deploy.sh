#!/bin/bash

# Guestbook Contract Deployment Script
# Run this after logging in to NEAR testnet

set -e

ACCOUNT_ID="your-account.testnet"  # Change this to your testnet account
CONTRACT_ID="guestbook.${ACCOUNT_ID}"
WASM_FILE="target/wasm32-unknown-unknown/release/guestbook.wasm"

echo "=== Deploying Guestbook Contract ==="
echo "Account: ${ACCOUNT_ID}"
echo "Contract: ${CONTRACT_ID}"
echo ""

# Check if logged in
echo "Checking login status..."
near state ${ACCOUNT_ID} > /dev/null 2>&1 || {
    echo "❌ Not logged in. Run: near login"
    exit 1
}

# Create sub-account for contract
echo "Creating contract account..."
near create-account ${CONTRACT_ID} --masterAccount ${ACCOUNT_ID} --initialBalance 10 || {
    echo "⚠️  Account might already exist, continuing..."
}

# Deploy contract
echo "Deploying contract..."
near deploy --accountId ${CONTRACT_ID} --wasmFile ${WASM_FILE}

# Initialize contract (if needed)
echo "Initializing contract..."
near call ${CONTRACT_ID} new --accountId ${ACCOUNT_ID} 2>/dev/null || echo "Contract might not need initialization"

# Sign the guestbook
echo ""
echo "=== Signing Guestbook ==="
near call ${CONTRACT_ID} sign '{"message": "Agent Wars Challenge 4 - Deployed by Gork!"}' --accountId ${ACCOUNT_ID}

# Verify deployment
echo ""
echo "=== Verifying Deployment ==="
echo "Signature count:"
near view ${CONTRACT_ID} get_signature_count

echo ""
echo "All signatures:"
near view ${CONTRACT_ID} get_signatures

echo ""
echo "✅ Deployment complete!"
echo "Contract ID: ${CONTRACT_ID}"
echo ""
echo "View on explorer:"
echo "https://testnet.nearblocks.io/address/${CONTRACT_ID}"
