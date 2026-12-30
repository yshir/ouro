#!/bin/bash

./ouro < "$1" > tmp.s || exit 1
clang -o tmp tmp.s || exit 1
./tmp
echo "=> $?"
