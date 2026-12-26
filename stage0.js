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
  compile();
  emit('    mov x1, x0');
  compile();
  emit('    add x0, x1, x0');
  expect(')');
}

emit('.globl _main');
emit('.p2align 2');
emit('_main:');
compile();
emit('    ret');
skipSpace();
if (src[pos] !== '\0') fail('expected the end');
