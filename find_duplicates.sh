#!/bin/bash

# Script to find duplicate filenames (ignoring paths) from file_list.txt
# Output will be shown in terminal and saved to duplicates.txt

input_file="file_list.txt"
output_file="duplicates.txt"

# Check if input file exists
if [ ! -f "$input_file" ]; then
    echo "Error: $input_file not found. Please run list_files.sh first."
    exit 1
fi

# Temporary file to store just filenames
temp_file=$(mktemp)

# Extract just filenames (basename) and count occurrences
awk -F'/' '{print $NF}' "$input_file" | sort | uniq -d > "$temp_file"

# Check if any duplicates were found
if [ ! -s "$temp_file" ]; then
    echo "No duplicate filenames found."
    rm "$temp_file"
    exit 0
fi

# Display results to terminal and save to file
{
    echo "Duplicate filenames found:"
    echo "-------------------------"

    # For each duplicate filename, find all its occurrences
    while IFS= read -r filename; do
        echo -e "\nFilename: $filename"
        echo "Paths:"
        grep -F "/$filename" "$input_file" | while read -r path; do
            echo "  $path"
        done
    done < "$temp_file"
} | tee "$output_file"

# Clean up
rm "$temp_file"
