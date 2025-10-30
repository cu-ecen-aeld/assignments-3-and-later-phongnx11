#!/bin/sh
# script for finder.sh
# Author : phongnx11

if [ "$#" -ne 2 ]
then
    echo "Agrument is not specified"
    exit 1
fi

writefile="$1"
writestr="$2"

writedir=$(dirname "$writefile")
mkdir -p "$writedir"
if [ $? -ne 0 ]; then
    echo "Error : cannot create directory $writedir"
    exit 1
fi

echo "$writestr" >> "$writefile" || {
    echo "Error:cannot write to $writefile"
    exit 1
}

exit 0