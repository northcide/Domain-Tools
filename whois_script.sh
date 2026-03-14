#!/bin/bash

# Script to perform whois on each domain in dnszones.txt, extract registrar and DNS servers, and output to CSV

input_file="INPUT_PATH_AND_FILE"
output_file="whois_results.csv"

# Write CSV header
echo "Domain,Registrar,DNS Servers" > "$output_file"

while IFS= read -r domain; do
    whois_output=$(whois "$domain")

    # Extract registrar (adjust grep pattern if needed)
    registrar=$(echo "$whois_output" | grep -i "registrar:" | head -1 | sed 's/.*: //' | sed 's/,//g')  # Remove commas for CSV safety

    # Extract DNS servers (Name Servers), join with semicolons to avoid CSV issues
    dns_servers=$(echo "$whois_output" | grep -i "name server:" | sed 's/.*: //' | tr '\n' ';' | sed 's/;$//')

    # Write to CSV (quote fields if necessary, but simplifying)
    echo "\"$domain\",\"$registrar\",\"$dns_servers\"" >> "$output_file"
done < "$input_file"

echo "Results saved to $output_file"
