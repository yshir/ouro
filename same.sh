#!/bin/bash
node stage0.js < "$1" > tmp1.s || exit 1
./ouro < "$1" > tmp2.s || exit 1
cmp tmp1.s tmp2.s && echo "same: $1"
