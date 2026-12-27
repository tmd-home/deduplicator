#!/bin/bash

# Script to list all files in current directory and subdirectories
# Output will be saved to 'file_list.txt' and printed to terminal

output_file="file_list.txt"

# Check if output file already exists
if [ -f "$output_file" ]; then
    echo "Warning: $output_file already exists. Overwriting..."
fi

# List all files recursively and save to file
find . -type f > "$output_file"

# Check if file was created successfully
if [ ! -f "$output_file" ]; then
    echo "Error: Failed to create $output_file"
    exit 1
fi

# Count the number of files found
file_count=$(wc -l < "$output_file")

# Display results to terminal
echo "Successfully listed $file_count files to $output_file"
cat "$output_file"
