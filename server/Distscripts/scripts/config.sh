#!/bin/sh

LOG=$(pwd)/log.txt
#echo "$LOG"
#:> $LOG

FULLPATH=$(pwd)
REMOVEPATH1=/login
REMOVEPATH2=/DistScripts/scripts

FULLPATH=${FULLPATH%%$REMOVEPATH1}
FULLPATH=${FULLPATH%%$REMOVEPATH2}

WORKSPACE=$FULLPATH

echo "Using workspace $WORKSPACE" >> $LOG


