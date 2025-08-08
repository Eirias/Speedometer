#!/bin/bash

# Find all swiftgen.yml files in the current directory and its subdirectories
swiftgen_files=$(find . -name "swiftgen.yml")

# Check if any files were found
if [[ -z "$swiftgen_files" ]]; then
  echo "No swiftgen.yml files found in the current directory or its subdirectories."
  exit 1
fi

# Iterate over each swiftgen.yml file and run SwiftGen
while IFS= read -r config_file; do
  echo "Executing SwiftGen for configuration: $config_file"
  if ! swiftgen config run --config "$config_file"; then
    echo "Error executing SwiftGen for $config_file"
  fi
done <<< "$swiftgen_files"
