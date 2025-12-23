#!/usr/bin/env bash
SCREEN_NAME=$1
screen -X -S  ${SCREEN_NAME} kill
echo " Killed Screen: ${SCREEN_NAME} "
exit 0