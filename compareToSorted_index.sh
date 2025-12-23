
#!/usr/bin/env bash


for filename in /home/jnewsome/compare_to_sorted_softlinks/bams/*; do

echo "samtools index ${filename}"
samtools index $filename


done

echo " DONE!!"

