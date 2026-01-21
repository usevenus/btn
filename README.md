# btn

Benchmarks for Perl object-oriented frameworks.

## Overview

This repository contains benchmarks comparing various Perl OO frameworks:

- [Venus](https://metacpan.org/pod/Venus)
- [Mo](https://metacpan.org/pod/Mo)
- [Mojo::Base](https://metacpan.org/pod/Mojo::Base)
- [Moo](https://metacpan.org/pod/Moo)
- [Moose](https://metacpan.org/pod/Moose)
- [Mouse](https://metacpan.org/pod/Mouse)

## Requirements

- Perl 5.x
- [hyperfine](https://github.com/sharkdp/hyperfine) (for startup/loading benchmarks)

Install hyperfine via Homebrew:

```
brew install hyperfine
```

## Benchmarks

### Class Loading (hyperfine)

Measures total time to start Perl, load the framework, and exit.

```
perl scripts/01-class-loading.pl
```

### Class Instantiation - Cold (hyperfine)

Measures total time to start Perl, load the framework, instantiate a class, and exit.

```
perl scripts/02-class-loading.pl
```

### Accessor Get/Set (Benchmark)

Measures in-process accessor performance after all modules are loaded.

```
perl -Ilib -Ilocal/lib/perl5 scripts/03-accessors.pl
```

## Notes

### Benchmarking Approaches

This project uses two different benchmarking tools depending on what is being measured:

**hyperfine** is used for startup and class loading benchmarks (`01-class-loading.pl`, `02-class-loading.pl`). It measures total wall-clock time for executing external commands, including:
- Process spawn overhead
- Perl interpreter startup
- Module compilation and loading
- Script execution

hyperfine provides statistical analysis with warmup runs, multiple iterations, and comparative output showing which command is fastest.

**Benchmark** (Perl's built-in module) is used for micro-benchmarks like accessor performance (`03-accessors.pl`). It measures in-process code execution after all modules are loaded. This isolates the specific operation being tested (e.g., getter/setter calls) without the overhead of process startup and module loading skewing results.

| Aspect | hyperfine | Benchmark |
|--------|-----------|-----------|
| Measures | Total process time | In-process execution |
| Best for | Startup, loading | Micro-benchmarks |
| Overhead | Process spawn per iteration | None (same process) |
| Output | Wall-clock time (ms) | Operations per second |

### Venus Accessor Performance

Venus accessors appear slower in micro-benchmarks compared to other frameworks. This is because Venus implements lifecycle hooks that allow users to hook into accessor triggers as well as get and set behaviors. When an accessor is used in Venus, at least three operations are performed internally to support this extensibility. This is a deliberate design trade-off favoring flexibility and introspection over raw accessor speed.
