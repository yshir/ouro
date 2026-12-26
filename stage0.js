const { readFileSync } = require('node:fs');

const src = readFileSync(0, 'utf-8') + '\0';

let pos = 0;

function fail(msg) {
  console.error(msg);
  process.exit(1);
}

function isSpace(c) {
  return c === ' ' || c === '\n' || c === '\t';
}

function isDigit(c) {
  return '0' <= c && c <= '9';
}

function isDelimiter(c) {
  return isSpace(c) || c === '(' || c === ')' || c === '\0';
}

function skipSpace() {
  while (isSpace(src[pos])) pos++;
}

function expect(c) {
  skipSpace();
  if (src[pos] !== c) fail(`expected ${c}`);
  pos++;
}

function more() {
  skipSpace();
  return src[pos] !== ')';
}

function readWord() {
  skipSpace();
  const start = pos;
  while (!isDelimiter(src[pos])) pos++;
  if (pos === start) fail('expected a word');
  return src.slice(start, pos);
}

function emit(line) {
  console.log(line);
}

function compile() {
  skipSpace();
  if (src[pos] === '(') compileList();
  else if (isDigit(src[pos])) emit(`    mov x0, #${readWord()}`);
  else fail(`unexpected ${readWord()}`);
}

function compileList() {
  expect('(');
  const name = readWord();
  if (name !== '+') fail(`unknown name: ${name}`);
  if (compileArgs() !== 2) fail('expected 2 arguments');
  emit('    add x0, x0, x1');
  expect(')');
}

function compileArgs() {
  let count = 0;
  while (more()) {
    compile();
    emit('    str x0, [sp, #-16]!'); // push
    count++;
  }
  for (let i = count - 1; i >= 0; i--) emit(`    ldr x${i}, [sp], #16`);
  return count;
}

emit('.globl _main');
emit('.p2align 2');
emit('_main:');
compile();
emit('    ret');
skipSpace();
if (src[pos] !== '\0') fail('expected the end');
