const { readFileSync } = require('node:fs');

const src = readFileSync(0, 'utf-8');
const n = Number(src);
if (!Number.isInteger(n)) {
  console.error(`expected a number, got ${src}`);
  process.exit(1);
}

console.log('.globl _main');
console.log('.p2align 2');
console.log('_main:');
console.log(`  mov x0, #${n}`);
console.log('  ret');
