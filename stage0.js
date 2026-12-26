const { readFileSync } = require('node:fs');

const src = readFileSync(0, 'utf-8') + '\0';

let pos = 0;

function fail(msg) {
  const line = src.slice(0, pos).split('\n').length;
  console.error(`line ${line}: ${msg}`);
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
  if (src[pos] === '\0') fail('missing )');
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
  else if (isDigit(src[pos])) emit(`    ldr x0, =${readWord()}`);
  else fail(`unexpected ${readWord()}`);
}

function compileList() {
  expect('(');
  const name = readWord();
  if (forms.has(name)) forms.get(name)();
  else fail(`unknown name: ${name}`);
  expect(')');
}

const forms = new Map([
  ['+', () => operate(2, '    add x0, x0, x1')],
  ['-', () => operate(2, '    sub x0, x0, x1')],
  ['*', () => operate(2, '    mul x0, x0, x1')],
  ['/', () => operate(2, '    sdiv x0, x0, x1')],
  ['%', compileRemainder],
  ['<', () => compare('lt')],
  ['<=', () => compare('le')],
  ['>', () => compare('gt')],
  ['>=', () => compare('ge')],
  ['==', () => compare('eq')],
  ['!=', () => compare('ne')],
]);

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

function operate(count, instruction) {
  if (compileArgs() !== count) fail(`expected ${count} arguments`);
  emit(instruction);
}

function compare(condition) {
  operate(2, '    cmp x0, x1');
  emit(`    cset x0, ${condition}`);
}

function compileRemainder() {
  operate(2, '    sdiv x2, x0, x1');
  emit('    msub x0, x2, x1, x0');
}

emit('.globl _main');
emit('.p2align 2');
emit('_main:');
compile();
emit('    ret');
skipSpace();
if (src[pos] !== '\0') fail('expected the end');
