#!/bin/bash
if [ $# -eq 0 ]; then
	echo "напиши название папки"
elif [ -d "$1" ]; then
	echo "папка $1 существует"
else
	echo "папка $1 не существует"
fi
