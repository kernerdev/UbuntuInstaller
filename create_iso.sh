#!/bin/bash

echo "Creating ISO image..."

if ! command -v genisoimage &> /dev/null; then
    echo "genisoimage is not installed. Please install it by running: sudo apt install genisoimage"
    exit 1
fi

if ! command -v openssl &> /dev/null; then
    echo "openssl is not installed. Please install it by running: sudo apt install openssl"
    exit 1
fi

read -s -p "Enter password: " PASSWORD

PASSWORD_HASH=$(openssl passwd -6 '$PASSWORD')

echo "Hashed password: $PASSWORD_HASH"

sed -i "s|password:.*|password: $PASSWORD_HASH|g" user-data 

genisoimage -output cidata.iso -volid CIDATA -joliet -rock user-data meta-data

echo "ISO image created successfully!"
