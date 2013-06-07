#!/bin/bash

source config.sh

usage()
{
cat << EOF
usage: $0 options

OPTIONS:
   -h      Show this message
   -p      The projects to put in the WAR
   -c      Name of context (ROOT) is default
   -d      Deploy
EOF
}

CONTEXT="ROOT"
OPT_DEPLOY="no"
OPT_PROJECTS=
OPT_TARGET=

while getopts “hp:c:d” OPTION
do
     case $OPTION in
         h)
             usage
             exit 1
             ;;
         t)
             OPT_TARGET=$OPTARG
             ;;
         p)
             OPT_PROJECTS=$OPTARG
             ;;
         d)
             OPT_DEPLOY=$OPTARG
             ;;
         c)
             CONTEXT=$OPTARG
             ;;
         ?)
             usage
             exit
             ;;
     esac
done

echo $OPT_DEPLOY
#echo $OPT_PROJECTS
#echo $OPT_TARGET

if  [[ -z $OPT_PROJECTS ]] 
then
     usage
     exit 1
fi



#First we check if this build needs a specific target. 
#For all practical manners we should allways apply "--target kikora" unless
#it is for StudyStep. This is a hack until the project them selv can annotate their
#configuration.
declare -A TARGETS=(["kikora"]="KikoraConfigKikoraFiles" ["studystep"]="KikoraConfigStudystepFiles")

if [[ $OPT_TARGET != "" ]]
then
	if [[ ${TARGETS[$OPT_TARGET]} == "" ]]
	then
		echo "Error, no such target: $OPT_TARGET"
		echo "Possible targets:"
		for K in "${!TARGETS[@]}"; 
		do
			echo "-t $K"
		done
		exit 1
	else
		target=${TARGETS[$OPT_TARGET]}
	fi	
fi

#exit 0

#nextistarget=0
#targetexpected=0

PROJECTS=("$OPT_PROJECTS")

#for var in $@
#do
#	if [[ $var == "--target" ]]
#	then
#		if [[ $target != "" ]]
#		then
#			echo "Error: Only one target can be set"
#			exit 1
#		else
#			nextistarget=1
#			targetexpected=1
#		fi
#	elif [[ $nextistarget == 1 ]]
#	then
#		target=$var
#		nextistarget=0
#	elif [[ $var != "--target" ]]
#	then
#		#echo $var
#		PROJECTS+=("$var")
#	fi	
#done

#if [[ $targetexpected == 1 ]]
#then
#	if [[  $target == "" ]]
#	then
#		echo "Error: '--target' specified but not set"
#		exit 1
#	elif [[ ${TARGETS[$target]} == "" ]]
#	then
#		echo "Error: No such target: $target"
#		echo "Possible targets:"
#		for K in "${!TARGETS[@]}"; 
#		do
#			echo "--target $K"
#		done
#		exit 1
#	else
#		target=${TARGETS[$target]}
#	fi
#fi

#Beginning the nesting of projects and jar files
declare -A ll		#A map: key=[name of project/jar-file] value=['lib' if a jar or 'dir' if project directory]
declare -A poutput	#A map: key=[absolute path of project] value=[project relative path to dir containg class files]

REGEX_IS_JAR_IN_PATH=^.*?kind=.+lib.*$
REGEX_IS_PROJECT_IN_PATH=^.*?kind=.+src.+path=.+'/'.+'/'.*$
REGEX_PROJECT_OUTPUT=^.*?kind=.+output.+path=.+'/'.*$

#Extracting the class path file for one project and processing it
function extractcp
{
	cpfile="$WORKSPACE/$1/.classpath"
	while read LINE
	do
		if [[ $LINE =~ $REGEX_IS_JAR_IN_PATH ]]
		then
			tmpPath=${LINE#*path='"'}
			tmpPath=${tmpPath%%'"'*}
			jar=${tmpPath##*'/'}		# ##=greedy #=non greedy
			
			absPath="$WORKSPACE/$tmpPath"		
			if [[ ! -f $absPath ]]		
			then
				#Maby it was a absolute path in the first place
				#So lets try that	
				if [[ ! -f $tmpPath ]]
				then
					#Maby it is located directly inside the project
					absPath="$WORKSPACE/$1/$tmpPath"
					if [[ ! -f $absPath ]]		
					then
						echo "In $1: No such file: $tmpPath"
						echo "In $1: No such file: $absPath"
						exit 1
					fi
				else
					absPath=$tmpPath
				fi
			fi

			if [[ ${ll[$absPath]} == "" ]]
			then
				ll[$absPath]="lib" 
				echo "Will add lib: $jar"
			fi
		elif [[ $LINE =~ $REGEX_IS_PROJECT_IN_PATH ]]
		then
			path=${LINE#*path='"'}
			path=${path%%'"'*}
			path=${path##*'/'}
			
			if [[ ${ll[$path]} == "" ]]
			then
				traverse $path
			fi

		elif [[ $LINE =~ $REGEX_PROJECT_OUTPUT ]]
		then
			output=${LINE#*path='"'}
			output=${output%%'"'*}
			if [[ ${poutput[$output]} == "" ]]
			then
				poutput[$1]=$output
			fi
			#echo "$output"
		fi
	done < $cpfile
}

#Handling of one project
function traverse 
{
	ARG=$1
	PROJECT="$WORKSPACE/$ARG"
	if [[ -d $PROJECT ]] 
	then 
		echo "Will import: $ARG" 
		ll[$ARG]="dir"
		extractcp $ARG
	else 
		echo "No such project: $ARG, build exited"
		exit 1
	fi
}

#Going through the main projects that need libraries
for ARG in ${PROJECTS[@]}; do
	traverse $ARG
done

#Calculating the numbers of jars and projects to be added to war
COUNTER_LIB=0
COUNTER_PRO=0

for K in "${!ll[@]}"; 
do
	if [[ ${ll[$K]} == "dir" ]]
	then
		(( COUNTER_PRO += 1 ))
	else
		(( COUNTER_LIB += 1 ))
	fi
done

echo "Building WAR file from $COUNTER_LIB libs(jars) and $COUNTER_PRO projects"

#Preparing the distro folder
rm -rf distro/
mkdir distro/

#Copying all jar files to distro folder
COUNTER_LIB_BUILD=0

for K in "${!ll[@]}"; 
do
	if [[ ${ll[$K]} == "lib" ]]
	then
		(( COUNTER_LIB += 1 ))
		./progress.sh "Importing $K" "$COUNTER_LIB" "$COUNTER_LIB_BUILD"
		#cp $WORKSPACE$K distro/
		cp $K distro/
	fi

	#echo $K --- ${ll[$K]}; 
done
./progress.sh "Importing libs(jars) from projects" "done"

#Creating jar files of all projects and add to distro folder
COUNTER_PRO_BUILD=0

for K in "${!ll[@]}"; 
do
	if [[ ${ll[$K]} == "dir" ]]
	then
		(( COUNTER_PRO_BUILD += 1 ))
		./progress.sh "Creating $K.jar" "$COUNTER_PRO" "$COUNTER_PRO_BUILD"
		./jarcreater.sh "$K" "$K" "${poutput[$K]}"
	fi

	#echo $K --- ${ll[$K]}; 
done
./progress.sh "Creating jar from projects" "done"

#Creating the layout for a WAR file

rm -rf $CONTEXT

mkdir $CONTEXT
mkdir $CONTEXT/WEB-INF
mkdir $CONTEXT/WEB-INF/classes		#Likely to be empty
mkdir $CONTEXT/WEB-INF/lib		#Our jars and 3rd party jars
#mkdir $CONTEXT/downloads		#Resources like ex ExerciseMaker
#mkdir $CONTEXT/WEB-INF/app		#Ex: Maude executable
#mkdir $CONTEXT/WEB-INF/arikantarell	
#mkdir $CONTEXT/WEB-INF/maudelica

#if [[ $target != "" ]]
#then
#	##Copying configuration files
#	scp $WORKSPACE/$target/serverside/common/*.xml ./$CONTEXT/WEB-INF
#
#	##Copying logging settings
#	scp $WORKSPACE/$target/serverside/common/logging.properties ./$CONTEXT/WEB-INF/classes
#else
#	echo "WARNING: No --target specified so no configuration files added "
#	echo "Possible targets:"
#		for K in "${!TARGETS[@]}"; 
#		do
#			echo "--target $K"
#		done
#fi

##Moving all jars from distro to lib
mv ./distro/* ./$CONTEXT/WEB-INF/lib

##Copying Maudelica
#scp $WORKSPACE/Maudelica2/*.maude ./$CONTEXT/WEB-INF/maudelica

##Copying AriKantarell
#scp $WORKSPACE/MaudeAriKantarell/*.maude ./$CONTEXT/WEB-INF/arikantarell

##Creating the maude environment
#scp $WORKSPACE/KikoraExternalLibs/kwas/maude/* ./$CONTEXT/WEB-INF/app
#mv ./$CONTEXT/WEB-INF/app/maude.linux64 ./$CONTEXT/WEB-INF/app/perl

#Creating the war
cd $CONTEXT
jar -cf $CONTEXT.war *
cd ..

rm -rf distro
mkdir distro

mv ./$CONTEXT/$CONTEXT.war ./distro
rm -rf $CONTEXT

RESULTS_SIZE=`stat -c %s ./distro/$CONTEXT.war`
DIR=`pwd`
echo "WAR created, located in $DIR/distro/$CONTEXT.war, size=$RESULTS_SIZE"

if [[ $OPT_DEPLOY != "no" ]]
then
	scp $DIR/distro/$CONTEXT.war lars@obstrep.2ldev.com:/var/lib/tomcat7/webapps/
fi





