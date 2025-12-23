#!/bin/bash

source_directory=$1
destination_directory=$2

# Iterate through files in the source directory
for file in "$source_directory"/*; do
    # Check if the item is a file (not a directory)
    if [ -f "$file" ]; then
        # Extract the filename without the path
        filename=$(basename "$file")
        
        # Create a soft link in the destination directory
        ln -s "$file" "$destination_directory/$filename"
        
        echo "Created soft link for $filename"
    fi
done
exit 0