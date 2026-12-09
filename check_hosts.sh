#!/usr/bin/env bash

while read -r ip host rest; do
  if [ -z "$ip" ] || [[ "$ip" == \#* ]]; then
    continue
  fi

  if [[ "$ip" == *:* ]]; then
    echo "INFO (IPv6): $ip -> $host"
    continue
  fi

  if [[ "$ip" =~ ^([0-9]{1,3}\.){3}[0-9]{1,3}$ ]]; then
    IFS='.' read -r a b c d <<< "$ip"
    if [ "$a" -le 255 ] && [ "$b" -le 255 ] && [ "$c" -le 255 ] && [ "$d" -le 255 ]; then
      echo "VALID IPv4: $ip -> $host"
    else
      echo "INVALID IPv4: $ip -> $host"
    fi
  else
    echo "INVALID IPv4: $ip -> $host"
  fi
done < /etc/hosts
