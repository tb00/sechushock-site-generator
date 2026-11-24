#!/bin/bash

SRC=../sechushock-knowledge-base
DST=/tmp/content

[[ -d $SRC ]] || { echo "Source directory $SRC missing!"; exit 1; }
rm -rf $DST/*
mkdir -p $DST && cp -a $SRC/* $DST/ || exit 2
cd $DST

# rename README.md to _index.md
find . -type f -name "README.md" -execdir mv {} _index.md \;

# convert legacy metadata to front matter
find . -type f -name "*.md" -exec sed -i -e 's/^\[metadata\]: # (\/\*/---/' -e 's/^\*\/)/---/' {} +
