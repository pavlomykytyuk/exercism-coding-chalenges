#!/usr/bin/env bash
set -o errexit
set -o nounset
set -o pipefail

input=$1
len=${#input}
rev=""

for (( i=len-1; i>=0; i-- )); do
  rev+="${input:$i:1}"
done

printf '%s\n' "$rev"