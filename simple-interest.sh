#!/bin/bash
# Calculates simple interest from user input.
# Formula: simple interest = (principal * rate * time) / 100

echo "Enter the principal:"
read -r p

echo "Enter the annual rate of interest (in %):"
read -r r

echo "Enter the time period in years:"
read -r t

for value in "$p" "$r" "$t"; do
  if ! [[ "$value" =~ ^[0-9]+(\.[0-9]+)?$ ]]; then
    echo "Error: enter only positive numbers, for example 1000 or 2.5." >&2
    exit 1
  fi
done

interest=$(LC_ALL=C awk -v p="$p" -v r="$r" -v t="$t" 'BEGIN { printf "%.2f", p * r * t / 100 }')

echo "The simple interest is: $interest"
