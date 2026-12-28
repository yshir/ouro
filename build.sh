#!/bin/bash
node stage0.js < ouro.ouro > tmp.s || exit 1
clang -o ouro tmp.s
