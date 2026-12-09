#!/usr/bin/env bash

files=$(find . -type f -name '*:Zone.Identifier')

if [[ -z "$files" ]]; then
    echo "No Zone.Identifier files found."
    exit 0
fi

echo "$files"
echo

read -r -p "Delete all files listed above? [y/N] " answer

if [[ "$answer" =~ ^[Yy]$ ]]; then
    find . -type f -name '*:Zone.Identifier' -delete
    echo "Deleted."
else
    echo "Cancelled."
fi
