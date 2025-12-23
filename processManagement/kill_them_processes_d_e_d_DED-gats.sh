#!/usr/bin/env bash
username=jnewsome
scriptName=/home/jnewsome/getDeadProcesses.py

deadfile="/home/${username}/deadProcessfile.txt"

echo "kill the bad process ! kill it with FIRE!!!!"


# get all of the T and Z state processes
top -b -n1 | grep Z > ${deadfile}
top -b -n1 | grep T >> ${deadfile}





# filter processes for username
python ${scriptName} -i ${deadfile} -u ${username}

# count processes left after filter
sizeA=$(wc -l ${deadfile})
sizearray=($sizeA)
size=${sizearray[0]}
echo "# of processes to kill = ${size}"

# sigterm processes nicely first
N=1
while IFS= read -r line
do
	((i=i%N)); ((i++==0)) && wait

	(
        read -ra rowArray -d '' <<< "$line"
		processName="${rowArray[0]}"
		kill ${processName}
    ) &

done < "${deadfile}"


# get all of the T and Z state processes that couldn't be sigterm'd
top -b -n1 | grep Z > ${deadfile}
top -b -n1 | grep T >> ${deadfile}

# filter processes for username
python ${scriptName} -i ${deadfile} -u ${username}

# count processes left after 2nd filter
sizeA=$(wc -l ${deadfile})
sizearray=($sizeA)
size=${sizearray[0]}
echo "# of processes that couldn't be stopped nicely = ${size}"




# sigkill processes 
N=1
while IFS= read -r line
do
	((i=i%N)); ((i++==0)) && wait

	(
        read -ra rowArray -d '' <<< "$line"
		processName="${rowArray[0]}"
		kill -9 ${processName}
    ) &

done < "${deadfile}"


echo "THEY R DEAD. D E D DED."

exit 0
