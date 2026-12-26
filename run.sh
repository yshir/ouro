#!/bin/bash

node stage0.js < "$1" > tmp.s || exit 1
clang -o tmp tmp.s || exit 1
./tmp
echo "=> $?"
