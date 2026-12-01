#!/bin/bash

# get unique IDs
uniqueIDs=($(sort -u id-list.txt))
# idArray=($(cat id-list.txt))
declare -A id_counts
# get 3 most frequent IDs, store in array
mapfile -t bottom3IDs < <(
    for id in "${uniqueIDs[@]}"
    do
    # get count of each ID. store in id_counts
        id_counts[$id]=$(cat id-list.txt | grep -c $id)
        echo "$id ${id_counts[$id]}"
    # Sort output by ID count. IDs with most occurances at the bottom.
    done | sort -n -k2 | head -n 3 | awk '{ print $1 }'
)
echo "The least 3 IDs are ${bottom3IDs[@]}"
echo "When multiplied together the answer is:"
echo $(("${bottom3IDs[0]}"*"${bottom3IDs[1]}"*"${bottom3IDs[2]}"))
