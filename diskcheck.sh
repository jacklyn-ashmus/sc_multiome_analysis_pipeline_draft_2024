#!/usr/bin/env bash

### Made by chatgpt


# Do find /nfs/lab -mindepth 1 -maxdepth 3 -type d > lab_dirs.txt instead
# find /nfs/lab -mindepth 1 -maxdepth 3 -type d > lab_dirs.txt
# echo '/nfs/lab\n' > lab_dirs0.txt
# cat lab_dirs0.txt lab_dirs.txt > lab_dirs_fin.txt

# ... so i can do parellel N=6 dirs at once


# Check if correct number of arguments are provided
if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <directory_path> <output_directory>"
    exit 1
fi

# Assign arguments to variables
directory_path="$1"
output_directory="$2"

# Check if the input directory exists
if [ ! -d "$directory_path" ]; then
    echo "Directory $directory_path does not exist."
    exit 1
fi

# Check if the output directory exists, if not, create it
if [ ! -d "$output_directory" ]; then
    mkdir -p "$output_directory"
fi

# Loop through the directory and 2 levels of sub-directories
find "$directory_path" -maxdepth 3 -type d | while read -r dir; do
    # Perform du command and output to a temporary file
    output_file="$output_directory/$(basename "$dir").txt"
    du -x -h "$dir" | sort -h | tail -n 300 | sort -hr > "$output_file"
    echo "Output written to $output_file"
done

echo "All operations completed."

exit 0