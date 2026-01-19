#!/bin/bash
#Generate N thread dumbs of the process PId with interval between each dump of T seconds

if [ "$#" -ne 4 ]; then
    echo Generate the JAVA Thread dump using the jstack command or jcmd command
    echo "**********************************************************************"
    echo "Usage: $0 <jstack OR jcmd> <PID> <Number_of_Dumps> <Interval_in_Seconds>"
    echo "**********************************************************************"
    exit 1
fi

JSTACK_OR_JCMD=$1
PID=$2
NUM_DUMPS=$3
INTERVAL=$4

if ! ps -p $PID > /dev/null; then
    echo "Error: No process found with PID $PID"
    exit 1
fi

if ! command -v jstack &> /dev/null; then
    echo "Error: jstack command not found. Please ensure JDK is installed and jstack is in your PATH."
    exit 1
fi

if ! [[ "$NUM_DUMPS" =~ ^[0-9]+$ ]] || [ "$NUM_DUMPS" -le 0 ]; then
    echo "Error: Number_of_Dumps must be a positive integer."
    exit 1
fi

if ! [[ "$INTERVAL" =~ ^[0-9]+$ ]] || [ "$INTERVAL" -lt 0 ]; then
    echo "Error: Interval_in_Seconds must be a non-negative integer."
    exit 1
fi

if [ "$JSTACK_OR_JCMD" != "jstack" ] && [ "$JSTACK_OR_JCMD" != "jcmd" ]; then
    echo "Error: First argument must be 'jstack' or 'jcmd'"
    exit 1
fi

for (( i=1; i<=NUM_DUMPS; i++ ))
do
    TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
    FILENAME="threaddump_${PID}_${TIMESTAMP}_dump${i}.txt"

    if [ "$JSTACK_OR_JCMD" == "jstack" ]; then
        jstack -l $PID > $FILENAME
    else
        jcmd $PID Thread.print > $FILENAME
    fi

    echo "Generated thread dump $i: $FILENAME"

    if [ $i -lt $NUM_DUMPS ]; then
        sleep $INTERVAL
    fi
done