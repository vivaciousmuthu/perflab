Automating Thread Dumps

The script will handle the validation of inputs and automate the generation of thread dumps. 

For example:     ./tddumbs.sh jstack 12345 5 10

This will generate 5 thread dumps at 10-second intervals and save them to files like threaddump_12345_<timestamp>_dump1.txt, threaddump_12345_<timestamp>_dump2.txt, and so on.
