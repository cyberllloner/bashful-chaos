#!/bin/bash

# Author: Hosein
# GitHub: https://github.com/cyberllloner

fline=$(sensors 2>/dev/null | grep -iE 'fan[0-9]*:' | head -1)
if [[ -z "$fline" ]]; then
  echo "No fan line in 'sensors'. Try: sensors | grep -i fan"
  exit 1
fi
fsensor=$(echo "$fline" | sed 's/:.*//' | sed 's/^[[:space:]]*//')

spinner=("|" "/" "-" "\\")
i=0
while true; do
  line=$(sensors 2>/dev/null | grep -iE 'fan[0-9]*:' | head -1)
  rpm=$(echo "$line" | grep -oE '[0-9]+' | head -1)
  [[ -z "$rpm" ]] && rpm=1

  if   (( rpm < 800 ));  then state="active (chilling)";     load="0.01"
  elif (( rpm < 1500 )); then state="active (sipping)";      load="0.12"
  elif (( rpm < 2500 )); then state="active (thinking)";     load="0.48"
  elif (( rpm < 3500 )); then state="active (sweating)";     load="1.00"
  elif (( rpm < 4500 )); then state="active (panicking)";    load="2.50"
  elif (( rpm < 5500 )); then state="degraded (crying)";     load="4.00"
  elif (( rpm < 6500 )); then state="failed (screaming)";    load="6.00"
  else                        state="failed (melting)";      load="9.99"
  fi

  if   (( rpm < 800 ));  then d=0.4
  elif (( rpm < 2000 )); then d=0.2
  elif (( rpm < 4000 )); then d=0.1
  elif (( rpm < 6000 )); then d=0.05
  else                        d=0.02
  fi

  printf '\033[H\033[2J'
  echo "  =============================================="
  echo "          FAN MOOD (live)"
  echo "  =============================================="
  echo
  printf '       %s     %s RPM\n' "${spinner[$i]}" "$rpm"
  echo
  echo "  State  : $state"
  echo "  Load   : $load"
  echo "  Sensor : $fsensor"
  echo
  echo "  Ctrl+C to exit"
  i=$(( (i + 1) % 4 ))
  sleep "$d"
done
