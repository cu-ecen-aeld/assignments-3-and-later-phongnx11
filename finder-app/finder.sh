#!/bin/sh
# script for finder.sh
# Author : phongnx11

if [ "$#" -ne 2 ]
then
    echo "Agrument is not specified"
    exit 1
fi

filesdir="$1"
searchstr="$2"

if [ ! -d "$filesdir" ]
then
    echo "Error: $1 is not a directory"
    exit 1
fi

#count file in dir
num_files=$(find "$filesdir" -type f 2>/dev/null | wc -l)

#grep string 
result_match=$(grep -r "$seachstr" "$filesdir" 2>/dev/null| wc -l) 

echo "The number of files are $num_files and the number of matching lines are $result_match"

exit 0