#!/bin/bash

# get unique IDs
uniqueIDs=($(sort -u id-list.txt))
# idArray=($(cat id-list.txt))
declare -A id_counts
# get 3 most frequent IDs, store in array
mapfile -t top3IDs < <(
    for id in "${uniqueIDs[@]}"
    do
    # get count of each ID. store in id_counts
        id_counts[$id]=$(cat id-list.txt | grep -c $id)
        echo "$id ${id_counts[$id]}"
    # Sort output by ID count. IDs with most occurances at the bottom.
    done | sort -rn -k2 | head -n 3 | awk '{ print $1 }'
)
echo "The top 3 IDs are ${top3IDs[@]}"
echo "When multiplied together the answer is:"
echo $(("${top3IDs[0]}"*"${top3IDs[1]}"*"${top3IDs[2]}"))
