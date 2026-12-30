#!/bin/bash
set -e
clang -o ouro ouro.s
./ouro < ouro.ouro > tmp1.s
clang -o ouro tmp1.s
./ouro < ouro.ouro > tmp2.s
clang -o ouro tmp2.s
./ouro < ouro.ouro > tmp3.s
cmp tmp2.s tmp3.s
cp tmp3.s ouro.s
