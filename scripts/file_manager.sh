#!/bin/bash

# Create logs directory
mkdir -p logs

LOG_FILE="logs/file_manager.log"

# Logging function
log() {
  echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" >> "$LOG_FILE"
}

# Check command
COMMAND=$1
FILE=$2

case "$COMMAND" in

  create)
    if [[ -z "$FILE" ]]; then
      echo "Usage: $0 create <filename>"
      exit 1
    fi

    if [[ -e "$FILE" ]]; then
      echo "File already exists!"
      log "Failed to create $FILE (already exists)"
    else
      touch "$FILE"
      echo "File created: $FILE"
      log "Created file: $FILE"
    fi
    ;;

  delete)
    if [[ -z "$FILE" ]]; then
      echo "Usage: $0 delete <filename>"
      exit 1
    fi

    if [[ -e "$FILE" ]]; then
      rm "$FILE"
      echo "File deleted: $FILE"
      log "Deleted file: $FILE"
    else
      echo "File does not exist"
      log "Failed to delete $FILE (not found)"
    fi
    ;;

  list)
    ls -l
    log "Listed files"
    ;;

  rename)
    NEW_NAME=$3

    if [[ -z "$FILE" || -z "$NEW_NAME" ]]; then
      echo "Usage: $0 rename <old_name> <new_name>"
      exit 1
    fi

    if [[ -e "$FILE" ]]; then
      mv "$FILE" "$NEW_NAME"
      echo "Renamed $FILE to $NEW_NAME"
      log "Renamed $FILE to $NEW_NAME"
    else
      echo "File does not exist"
      log "Failed to rename $FILE (not found)"
    fi
    ;;

  *)
    echo "Invalid command"
    echo "Usage: $0 {create|delete|list|rename}"
    ;;

esac