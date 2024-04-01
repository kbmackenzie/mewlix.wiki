#!/bin/sh

if [ -z $1 ]; then
    echo "No pattern specified!"
    exit 1
fi

grep --exclude-dir='.git' -Rni . -e $1
