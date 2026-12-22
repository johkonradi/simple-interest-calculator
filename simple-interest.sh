#!/bin/bash

# Simple Interest Calculator

echo "Simple Interest Calculator"

# Get user input
read -p "Enter principal amount: " principal
read -p "Enter rate of interest (%): " rate
read -p "Enter time period (years): " time

# Calculate simple interest
interest=$(awk -v p="$principal" -v r="$rate" -v t="$time" \
    'BEGIN {printf "%.2f", (p * r * t) / 100}')

# Display result
echo "Simple Interest: $interest"
