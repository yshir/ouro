const { readFileSync } = require('node:fs');

const src = readFileSync(0, 'utf-8') + '\0';

let pos = 0;
let labelCount = 0;
let locals = [];
const globals = [];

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
  return isSpace(c) || c === '(' || c === ')' || c === '"' || c === ';' || c === '\0';
}

function skipSpace() {
  while (isSpace(src[pos]) || src[pos] === ';') {
    if (src[pos] === ';') skipComment();
    pos++;
  }
}

function skipComment() {
  while (src[pos] !== '\n' && src[pos] !== '\0') pos++;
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
  else if (src[pos] === '"') compileString();
  else if (src[pos] === "'") compileChar();
  else if (isDigit(src[pos])) emit(`    ldr x0, =${readWord()}`);
  else access('ldr', readWord());
}

function compileBody() {
  compile();
  while (more()) compile();
}

function compileList() {
  expect('(');
  const name = readWord();
  if (forms.has(name)) forms.get(name)();
  else compileCall(name);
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
  ['do', compileBody],
  ['var', compileVar],
  ['set', compileSet],
  ['if', compileIf],
  ['while', compileWhile],
  ['load', () => operate(2, '    ldr x0, [x0, x1, lsl #3]')],
  ['load8', () => operate(2, '    ldrb w0, [x0, x1]')],
  ['store', () => operate(3, '    str x2, [x0, x1, lsl #3]')],
  ['store8', () => operate(3, '    strb w2, [x0, x1]')],
  ['and', () => compileLogic('cbz')],
  ['or', () => compileLogic('cbnz')],
  ['def', () => fail('missing ) before this def')],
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

function compileCall(name) {
  const count = compileArgs();
  if (name[0] === '_') emit(`    bl ${name}`);
  else emit(`    bl "${name}/${count}"`);
}

function access(instruction, name) {
  const i = locals.lastIndexOf(name);
  if (i >= 0) {
    emit(`    ${instruction} x0, [x29, #${16 + 8 * i}]`);
  } else if (globals.includes(name)) {
    emit(`    adrp x1, "${name}"@PAGE`);
    emit(`    ${instruction} x0, [x1, "${name}"@PAGEOFF]`);
  } else {
    fail(`undefined variable: ${name}`);
  }
}

function compileSet() {
  const name = readWord();
  compile();
  access('str', name);
}

function compileVar() {
  const name = readWord();
  compile();
  locals.push(name);
  if (locals.length > 60) fail('too many variables');
  access('str', name);
}

function compileIf() {
  const end = labelCount++;
  compile();
  while (more()) {
    const next = labelCount++;
    emit(`    cbz x0, L${next}`);
    compile();
    emit(`    b L${end}`);
    emit(`L${next}:`);
    if (more()) compile();
  }
  emit(`L${end}:`);
}

function compileWhile() {
  const begin = labelCount++;
  const end = labelCount++;
  emit(`L${begin}:`);
  compile();
  emit(`    cbz x0, L${end}`);
  compileBody();
  emit(`    b L${begin}`);
  emit(`L${end}:`);
}

function compileLogic(branch) {
  const end = labelCount++;
  compile();
  while (more()) {
    emit(`    ${branch} x0, L${end}`);
    compile();
  }
  emit(`L${end}:`);
}

function compileString() {
  const start = pos++;
  while (src[pos] !== '"') {
    if (src[pos] === '\\') pos++;
    if (src[pos] === '\0') fail('missing "');
    pos++;
  }
  pos++;
  const label = labelCount++;
  emit('    .cstring');
  emit(`L${label}:`);
  emit(`    .asciz ${src.slice(start, pos)}`);
  emit('    .text');
  emit(`    adrp x0, L${label}@PAGE`);
  emit(`    add x0, x0, L${label}@PAGEOFF`);
}

function compileChar() {
  pos++;
  let c = src[pos++];
  if (c === '\\') c = decodeEscape(src[pos++]);
  if (src[pos++] !== "'") fail("missing '");
  emit(`    ldr x0, =${c.charCodeAt(0)}`);
}

function decodeEscape(c) {
  if (c === 'n') return '\n';
  if (c === 't') return '\t';
  return c;
}

function compileDef() {
  const name = readWord();
  locals = [];
  expect('(');
  while (more()) locals.push(readWord());
  expect(')');
  emit(`"${name}/${locals.length}":`);
  emit('    stp x29, x30, [sp, #-496]!');
  emit('    mov x29, sp');
  for (let i = 0; i < locals.length; i++) emit(`    str x${i}, [x29, #${16 + 8 * i}]`);
  compileBody();
  emit('    ldp x29, x30, [sp], #496');
  emit('    ret');
}

function compileGlobal() {
  const name = readWord();
  globals.push(name);
  emit('    .data');
  emit('    .p2align 3');
  emit(`"${name}":`);
  emit(`    .quad ${readWord()}`);
  emit('    .text');
}

function compileDecl() {
  expect('(');
  const kind = readWord();
  if (kind === 'def') compileDef();
  else if (kind === 'global') compileGlobal();
  else fail(`expected def or global, got ${kind}`);
  expect(')');
}

emit('.globl _main');
emit('.p2align 2');
emit('_main:');
emit('    b "main/0"');
skipSpace();
while (src[pos] !== '\0') {
  compileDecl();
  skipSpace();
}
