## This file gives code to be run on a Unix/Linux command line

######## Part 1, the safe stuff ###############
## Very basics: moving around, looking at stuff (these are safe commands)
## Save this script, alice.txt, and humanchr22.fa to the same folder. Name the folder "commandsfiles"

## where am I in the file tree? aka "print working directory". Returns what folder you're in on your computer
pwd

## what files are in this directory/folder?
ls

## change directories (folders)
cd 
cd ..

## look inside a file without editing it
less alice.txt

## count the number of lines in a file
wc -l alice.txt

#################################
## A little less safe: Copy a file
cp alice.txt alice2.txt

## Moving on to text processing
## Counting the letter "I" in a text file
## These two do the same thing, just read in the alice.txt file differently
tr -cd 'I' < alice.txt | wc -c

cat alice.txt | tr -cd "I" | wc -c

## Similar, but can also be used for strings
grep -o I alice.txt | wc -l
## For example
grep -o "Alice" alice.txt | wc -l
grep -o "GATTACA" human_chr22.fa | wc -l


## You can and should pick apart piped statments to see what intermediates look like - if the file is large, pipe to "head" instead of just letting it print
## So you can see what it's doing. 
grep -o "GATTACA" human_chr22.fa | head 
## Remember that newline characters (\n) that you can't see count as characters too for these grep statements - so using wc -c instead of wc -l will result in double the correct value


## To download the human genome from the command line
## Warning: this will take a while and be ~3 GB. Don't run this at home if your internet is slow or you pay for your internet data by usage. 
curl -O ftp://ftp.ncbi.nlm.nih.gov/refseq/H_sapiens/annotation/GRCh38_latest/refseq_identifiers/GRCh38_latest_genomic.fna.gz

## Demo of a small loop (loops through and prints each letter)
for letter in A C G T; do echo $letter; done

## Save values into a variable (backticks)
basecount=`grep -o $letter human_chr22.fa | wc -l`
## Print the value in the variable
echo $basecount

## "Fancy" version of counting bases and outputting to a file
## Note that this doesn't include lowercase or N bases - how would you do those?
for letter in A C G T; do basecount=`grep -o $letter human_chr22.fa | wc -l`; echo $letter $basecount >> basecount3.txt; done



############################
## R code for plotting (base R) - note color coding is a bit wonky because the file isn't saved as .R
###########################

basecount <- read.table("basecount3.txt", header=F)

head(basecount)

## Ok, but axis labels aren't great
plot(basecount$V2)

## Change axis labels by custom-specifying axes (run one line at a time to see what each does)
plot(basecount$V2, axes=F)
axis(2)
axis(1, at=1:4, labels=basecount$V1)

## Even nicer: change x and y labels, make y axis start at 0
plot(basecount$V2, axes=F, xlab="nucleotide base", ylab="count", ylim=c(0,max(basecount$V2)))
axis(2)
axis(1, at=1:4, labels=basecount$V1)
box()
