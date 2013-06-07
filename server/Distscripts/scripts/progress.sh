#!/bin/bash

BASE="...................................................................................................................................................................................................................."

PROCESS=$1
NUMPROCESSES=$2
PROGRESS=$3

if [ "$NUMPROCESSES" == "done" ]
then
	PERCENT=100

	PROGRESS="$PERCENT%"

	LENGTH_PROCESS=${#PROCESS}
	LENGTH_PROGRESS=${#PROGRESS}

	TOT_LENGTH=$((LENGTH_PROCESS + LENGTH_PROGRESS))

	width=`tput cols`
	width=$((width - TOT_LENGTH))
	DOTS=${BASE:0:width}

	echo  "$PROCESS$DOTS$PROGRESS"
else
	PERCENT=$(( PROGRESS *100 / NUMPROCESSES  ))

	PROGRESS="($PROGRESS/$NUMPROCESSES) $PERCENT%"

	LENGTH_PROCESS=${#PROCESS}
	LENGTH_PROGRESS=${#PROGRESS}

	TOT_LENGTH=$((LENGTH_PROCESS + LENGTH_PROGRESS))

	width=`tput cols`
	width=$((width - TOT_LENGTH))
	DOTS=${BASE:0:width}

	echo -ne  "$PROCESS$DOTS$PROGRESS\033[0K\r"
fi 





#for ((i=1; i<$items+1; i+=1)); do
#
#    width=`tput cols`
#
#    progress="Processed $i/$items\r"
#
#    length=${#progress}
#
#    offset=$width-$length
#
#    dots=""
#
#    for((t=0; t<offset; t+=1)); do
#	dots="$dots."
#    done
#
#    echo -n -e "$dots$progress"
#done

#dots=""

#for((t=0; t<width; t+=1)); do
#	dots="$dots."
#done

#echo -n -e "$dots"
#echo  -e "Finished"
