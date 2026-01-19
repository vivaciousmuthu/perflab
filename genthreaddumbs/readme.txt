How to Use the Shell Script

This script validates the inputs and generates thread dumps using either jstack or jcmd.

Usage:  ./tddumbs.sh <jstack OR jcmd> <PID> <Number_of_Dumps> <Interval_in_Seconds>

<jstack OR jcmd>: Specify whether to use jstack or jcmd.
<PID>: The process ID of the Java process.
<Number_of_Dumps>: The number of thread dumps to generate.
<Interval_in_Seconds>: The pause (in seconds) between each thread dump.

Example:

./tddumbs.sh jstack 12345 5 10

This command generates 5 thread dumps for the Java process with PID 12345, with a 10-second interval between each dump.

First Run

If you run the script without any arguments:  ./tddumbs.sh

You will see the following output:

Generate the JAVA Thread dump using the jstack command or jcmd command
**********************************************************************************
Usage: ./tddumbs.sh <jstack OR jcmd> <PID> <Number_of_Dumps> <Interval_in_Seconds>
***********************************************************************************

Automating Thread Dumps

The script will handle the validation of inputs and automate the generation of thread dumps. 

For example:     ./tddumbs.sh jstack 12345 5 10

This will generate 5 thread dumps at 10-second intervals and save them to files like threaddump_12345_<timestamp>_dump1.txt, threaddump_12345_<timestamp>_dump2.txt, and so on.
