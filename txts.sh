#!/bin/bash
if [ $# -eq 0 ]; then
	echo "Напиши path"
		exit 1
else
	for f in "$1"/*.txt; do
		if [ -f "$f" ]; then
			echo "Нашёл файл: $f"
		fi
	done
fi
