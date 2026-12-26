#!/bin/bash

echo "$1" | node stage0.js > tmp.s || exit 1
clang -o tmp tmp.s || exit 1
./tmp
echo "=> $?"
