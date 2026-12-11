#!/usr/bin/env bash

for file in /home/shared/shared_all/l.morotti/annotation/*helixer.gff3
do
	ass=$(basename $file .helixer.gff3)

	ref=/home/shared/shared_all/l.morotti/assembly/${ass}*.chr.assembly.fasta
	gff=${file}
	dir=/home/shared/shared_all/l.morotti/orthofinder/

    sed -i 's/_RagTag//' ${gff}
	
	agat_sp_extract_sequences.pl \
	-g ${gff} \
	-f ${ref} \
	-p \
	-o ${dir}/${ass}.protein.fa
	
	#dir=../orthofinder/bed/
	#awk 'OFS="\t" {split($NF,name,";");split(name[1],id,"="); if($3=="mRNA") print $1,$4,$5,id[2]}' ${gff} > ${dir}/${ass}.bed

done
