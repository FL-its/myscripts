#!/bin/bash
if [ $# -eq 0 ]; then
	echo "укажите файл"
		exit 1
elif [ ! -d "$1" ]; then
	echo "папки $1 нет"
		exit 1
fi

dest="/home/flits/backups"
tar -czf "$dest/backup_$(date +%Y-%m-%d_%H-%M).tar.gz" "$1"
find "$dest" -name "backup_*.tar.gz" -mtime +7 -delete
echo "готово: $(date)" >> "$dest/backup.log"

