#!/usr/bin/env bash

input_file=$1
file_exists=0

     if [ -f "${input_file}" ]; then
                       input_file_size=$(stat -c %s ${input_file})
                       # echo "$combo fs = $sort_file_size"
                       if [ $input_file_size > 0 ]; then
                                file_exists=2 # file exists and is bigger than zero bytes
                            else
                                file_exists=1  # file exists, but size is zero bytes
                       fi
                    else
                        file_exists=0 # file doesn't exist at all
               
    fi

echo "$file_exists"

exit 0