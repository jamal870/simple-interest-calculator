#!/usr/bin/env bash
set -euo pipefail

read -rp 'Enter principal amount: ' p
read -rp 'Enter annual interest rate (%): ' r
read -rp 'Enter time period in years: ' t

for value in "$p" "$r" "$t"; do
  if [[ ! "$value" =~ ^[0-9]+([.][0-9]+)?$ ]]; then
    echo 'Please enter non-negative numbers.' >&2
    exit 1
  fi
done

awk -v p="$p" -v r="$r" -v t="$t" 'BEGIN { printf "Simple interest: %.2f\n", p*r*t/100 }'
