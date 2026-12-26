# Rattle from Beginner to Project Practice - Code Listings

English | [日本語](README.ja.md) | [简体中文](README.zh-CN.md) | [繁體中文](README.zh-TW.md) | [Deutsch](README.de.md) | [Español](README.es.md)

## About This Book

Rattle is a verification-first systems programming language open-sourced by Anthropic on 2026-12-17: Rust-style, with dependent types, where a program must ship mathematical proofs alongside its code to pass the build—code without proofs does not even compile. It moves formal verification from "post-hoc sampling" to "whole-program at compile time," but the barrier comes with it: how to write proofs, how to read verification failures, and whether this toolchain is worth investing in are topics almost no one has covered systematically outside the official documentation.

This book is for engineers and students with a Rust or similar systems-language background who want to experience formal verification hands-on on a real toolchain: starting from receiving the first verification receipt, through contract writing and failure diagnosis, to reproducing the official verification examples, all advancing on the real Bazel toolchain.

What you take away from this book is more than syntax: Volume 5 uses the 3 parser bugs disclosed the day after release to answer "what exactly is it that you proved," and delivers a three-tier stay-or-go decision checklist plus a verification-thinking asset table transferable to neighboring systems such as Lean and SPARK—even if you no longer use Rattle in the future, this framework remains usable.

## What Makes This Book Different

- **Companion repository positioning**: All code listings in the book are collected chapter by chapter in the companion repository zcqiand/rattle-book, corresponding one-to-one with the (Listing N-M) caption blocks in the text, for side-by-side reference.
- **Per-chapter deliverables**: Each chapter is bound to executable deliverables—command cards, comparison tables, troubleshooting checklists, retrospective frameworks. What you take away is reusable files, not "roughly understood."
- **Discipline of measured and claimed accounting**: Official claims and the author's measurements are stated separately; any command or number not actually run on the author's machine is marked "not reproduced locally" wherever it appears, with no pretending it was measured.
- **Three reproduction cases**: Volume 4 reproduces rattle's three official examples contract-first—zlib (skeleton chapter), ray_tracer and exprc (from skeleton to verification passing end to end, plus re-verification with deliberately injected bugs)—plus a contract-coverage breakdown chapter for bob v1.1.1.
- **An honest stance on disclosing an orphaned project**: rattle is a research preview; upstream is unmaintained, accepts no contributions, and has zero releases. The book discloses this state honestly, trading "perhaps the only singular record of a discontinued language" for the reader's clear-eyed view.
- **Three-layer attribution of real bugs**: Using the 3 parser bugs in the community issue #53 disclosed the day after release as material, each case is reviewed through a "spec / proof / model" three-layer framework.

## Case Repositories

The book's companion repository is the code-excerpt repository zcqiand/rattle-book; reproduction code is organized by chapter in subdirectories of the companion repository, and the official original repositories are linked in the table below, reposted without any modification.

| Repository | Description |
| :--------- | :------------- |
| zcqiand/rattle-book | Companion repository for this book: chapter code listings in per-chapter directories, including reproduction code and errata |
| anthropics/rattle | rattle official repository (research preview): compiler, antt, x86-model, and the zlib/ray_tracer/exprc examples |
| Bndrwe/bob | bob official repository: the version broken down in this book is tag v1.1.1 (MIT license) |

## About the Code Listings

All code listings in this book are collected in this directory, corresponding to the (Listing N-M) caption blocks in the manuscript.

### Environment

```bash
All code and commands in this book were measured on the following frozen versions (Windows/macOS readers see the honest notes below):

| Component | Version |
|------|------|
| rattle | commit-3237c14 (initial release 2026-12-17, the only commit in the repository) |
| bob | 1.1.1 |
| bazel | 9.3.1 (rattle official .bazelversion pin) |
| rules_rust | 0.74.0 |
| rust_toolchain | nightly-2026-08-15 |

- Environment scope: measured on a Linux x86-64 host (AVX2 instruction set required). The official bootstrap threshold is 12 cores / 32 GiB RAM (16 GiB for running verification); the author completed source placement and environment verification on a 2-core, 1.9 GiB cloud host. Full bootstrap and verification runs were not reproduced on the author's machine, and every place in the text that touches on them is noted.
- Windows readers: enter a Linux environment via WSL and follow the same path (official documentation position; not measured by the author); macOS not measured.
- This book uses no Docker/containers throughout; the rattle compiler has no precompiled distribution, and the only way to obtain it is bootstrapping from source (official README position). Bazel builds require network access; offline environments must pre-populate a dependency directory (distdir).
```

### Directory Structure

```
src/
├── 代码清单2-* … 代码清单24-*   # Chapters 2-24, 99 listing files in total (named "代码清单N-M_ 描述.扩展名")
└── extracted_code_manifest.json   # Index of all listings (title/lang/chapter_file/line/extracted_file/source)
```

## Resources

- Companion code repository: https://github.com/zcqiand/rattle-book
- Errata and issue feedback: https://github.com/zcqiand/rattle-book/issues
- Email: 1282301776@qq.com
