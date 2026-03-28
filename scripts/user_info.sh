#!/bin/bash

# Exit on errors
set -e

# Create logs directory if it doesn't exist
LOG_DIR="logs"
LOG_FILE="$LOG_DIR/user_info.log"

mkdir -p "$LOG_DIR"

# Function to log messages
log() {
  echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" >> "$LOG_FILE"
}

# Function to handle errors
error_exit() {
  echo "Error: $1"
  log "ERROR: $1"
  exit 1
}

#prompt for name
read -p "Enter your name: " name

if [[ -z "$name" ]]; then
  error_exit "Name cannot be empty"
fi

echo "Hello, $name"
log "User entered name: $name"

#prompt for age and validate if it is a number
while true; do
  read -p "Enter a number: " age

  if [[ "$age" =~ ^[0-9]+$ ]]; then
    echo "Valid number: $age"
    log "User entered valid age: $age"
    break
  else
    echo "Please enter a valid age."
    log "Invalid age range: $age"
  fi
done

#prompt for country
read -p "Enter your country: " country

if [[ -z "$country" ]]; then
  error_exit "Country cannot be empty"
fi

echo "$name is from $country"
log "User is from: $country"



