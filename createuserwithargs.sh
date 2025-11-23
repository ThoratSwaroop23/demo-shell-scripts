#!/bin/bash

echo "**************Creation O:f User Started*****************"

sudo useradd -m "$1"

echo -e "$2\n$2" | sudo passwd "$1"

echo "*************Creation Of User Completed****************"

sudo userdel $1

echo "*************deletion Of User Completed****************"

cat /etc/passwd | grep $1 | wc
