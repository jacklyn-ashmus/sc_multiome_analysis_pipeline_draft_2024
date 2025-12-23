#!/usr/bin/env bash

file_exists=$1
input_file=$2 


if [ "$input_file_exists" == 0 ]; then
      echo "    input file: ${input_file} DOES NOT EXIST"
    elif [ "$input_file_exists" == 1  ]; then
       echo "    input file: ${input_file} IS EMPTY"
    elif [ "$input_file_exists" == 2 ]; then
        dummy=1
    else
        dummy=1
fi



exit 0