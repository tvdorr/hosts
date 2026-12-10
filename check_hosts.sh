#!/usr/bin/env bash

verifica_dns() {
  local host="$1"
  local ip="$2"
  local dns="$3"

  local raspuns
  raspuns=$(dig +short @"$dns" "$host" A)

  if echo "$raspuns" | grep -qx "$ip"; then
    return 0
  else
    return 1
  fi
}

DNS_SERVER="${1:-8.8.8.8}"

while read -r ip host rest; do
  if [ -z "$ip" ] || [[ "$ip" == \#* ]] || [ -z "$host" ]; then
    continue
  fi

  if [[ "$ip" == *:* ]] || [[ "$ip" == 127.* ]]; then
    echo "SKIP: $ip ($host)"
    continue
  fi

  if verifica_dns "$host" "$ip" "$DNS_SERVER"; then
    echo "OK DNS ($DNS_SERVER): $host -> $ip"
  else
    echo "DIFERIT / NEGASIT pe $DNS_SERVER: $host -> $ip"
  fi
done < /etc/hosts

echo "Modificat de Maria Matei"

