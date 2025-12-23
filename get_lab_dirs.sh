#!/usr/bin/env bash

( $(find /nfs/lab/ -mindepth 1 -maxdepth 3 -type d) ) > /nfs/lab/jnewsome/lab_dirs.txt
echo " DONE!!"
exit 0