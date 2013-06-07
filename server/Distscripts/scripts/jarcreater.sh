#!/bin/bash

source config.sh

set -e

#Setting working dir
DISTRO_PATH=$(pwd)/distro
cd $WORKSPACE/..

#DataType
file=$WORKSPACE/$1
echo "Creating $2.jar" >> $LOG

if [ -d $file ]
then 
	echo "Found directory $1" >> $LOG  
else
	echo "Did not find directory $1" >> $LOG 
	exit 1
fi

[ $3  ] && file=$WORKSPACE/$1/$3

cd ${file}



echo "Going to $file"  >> $LOG

echo "Packing all subdirs"  >> $LOG

jar cf ${DISTRO_PATH}/$2.jar . #>> $LOG
echo "Created $2.jar" >> $LOG
echo "" >> $LOG


