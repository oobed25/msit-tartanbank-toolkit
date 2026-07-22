#!/bin/bash

CRED_FILE="secrets/credentials.txt"
HASH_FILE="secrets/operator.hash"

operator_id=$(grep "operator_id:" "$CRED_FILE" | cut -d':' -f2 | tr -d ' ')
passphrase=$(grep "passphrase:" "$CRED_FILE" | cut -d':' -f2 | tr -d ' ')

hash=$(echo -n "$passphrase" | sha256sum | cut -d' ' -f1)

echo "operator_id: $operator_id" > "$HASH_FILE"
echo "passphrase_hash: $hash" >> "$HASH_FILE"

echo "Stored hashed credential for $operator_id in $HASH_FILE"