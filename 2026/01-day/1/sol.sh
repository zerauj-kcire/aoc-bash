#!/bin/bash

[ -d out ] && rm -r out;
mkdir out;

input="input.txt";
# input="try";

sort -n $input | uniq -c | sort -n | tail -3 | cut -c1-8 --complement > out/3;
gawk 'BEGIN {a=1} {a*=$1} END {print a}' out/3 | numfmt --grouping;
