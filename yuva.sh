#!/bin/bash

echo "===== DISK CLEANER ====="

echo "Searching files larger than 100MB..."

files=()

while IFS= read -r -d '' file
do
    files+=("$file")
done < <(find "$HOME" -type f -size +100M -print0)

if [ ${#files[@]} -eq 0 ]; then
    echo "No large files found!"
    exit 0
fi

echo "===== LARGE FILES ====="

for file in "${files[@]}"
do
    ls -lh -- "$file"
done

read -p "Do you want to delete these files? (yes/no): " choice

if [ "$choice" = "yes" ]; then

    for file in "${files[@]}"
    do
        rm -i -- "$file"
    done

    echo "Cleaning completed!"

else
    echo "Deletion cancelled!"
fi
