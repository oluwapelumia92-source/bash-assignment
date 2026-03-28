#!/bin/bash

read -p "Enter a directory name" directory

if [ -d "$directory" ]; then
  echo "Directory exists"
else
  echo "Directory does not exist"
fi

DIR="backups"

 $DIR < tar -czf backup_$(date +%Y-%m-%d_%H-%M-%S).tar.gz ackups/

ls -1t "$DIR"/backup_*.tar.gz 2>/dev/null | tail -n +6 | xargs rm -f