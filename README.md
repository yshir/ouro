# ouro

A tiny self-hosting language that compiles to arm64 assembly.

```console
$ cat examples/fib.ouro
(def print-number (n)
  (if (>= n 10) (print-number (/ n 10)))
  (_putchar (+ 48 (% n 10))))

(def fib (n)
  (if (< n 2) n
      (+ (fib (- n 1)) (fib (- n 2)))))

(def main ()
  (print-number (fib 30))
  (_putchar 10)
  0)
```

ouro has S-expression syntax and a single type, 64-bit integers. Its compiler,
`ouro.ouro`, is written in ouro.

## Requirements

- Apple Silicon Mac
- clang (`xcode-select --install`)

## Build

`ouro.s` is the compiler's own output, checked in so that you can build it with
just clang:

```console
$ clang -o ouro ouro.s
```

The compiler reproduces `ouro.s` from its own source:

```console
$ ./ouro < ouro.ouro | cmp - ouro.s && echo same
same
```

## Usage

```console
$ ./ouro < examples/fib.ouro > fib.s
$ clang -o fib fib.s
$ ./fib
832040
```

## Files

```
.
├── ouro.ouro   # the compiler, written in ouro
├── ouro.s      # its output when compiling itself
├── stage0.js   # the first compiler, written in JavaScript
├── build.sh    # rebuilds the compiler and updates ouro.s
├── run.sh      # compiles and runs a program
└── examples/   # sample programs
```

## Related

- **[ouro-book](https://yshir.github.io/ouro-book/)**\
  a step-by-step book on building ouro from scratch, starting with a 14-line compiler in JavaScript.
- **[ouro-syntax](https://github.com/yshir/ouro-syntax)**\
  syntax highlighting for `.ouro` files in VS Code.
