# ouro

A tiny language that compiles to arm64 assembly. The goal is to make it
self-hosting.

**Work in progress.** There is nothing to run yet.

This is what it will look like:

```lisp
(def fib (n)
  (if (< n 2)
      n
      (+ (fib (- n 1)) (fib (- n 2)))))

(def main () (fib 10))
```

ouro will have S-expression syntax and a single type, 64-bit integers.
