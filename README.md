# multi-tu-cpuid-c17

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25305932.svg)](https://doi.org/10.5281/zenodo.25305932)
[![Standard: ISO C17](https://img.shields.io/badge/Standard-ISO%20C17-00599C.svg)]()
[![ORCID](https://img.shields.io/badge/ORCID-0009--0009--8291--4263-A6CE39.svg)](https://orcid.org/0009-0009-8291-4263)
[![Bitcoin Prior Art](https://img.shields.io/badge/Bitcoin%20Block-%23980431-F7931A.svg)](proof/registrarobra/README.md)

**Reproducible artifact for ZND-08:** *"Translation-Unit Isolation (Portable TU1 vs. AVX2 TU2) for Safe Runtime CPUID Dispatch in ISO C17"* (R. Morbeck, Merun Labs, Brasília, DF, Brazil).

## Overview

A zero-dependency ISO C17 multi-translation-unit artifact demonstrating how to ship a single x86-64 binary that accelerates on AVX2 CPUs without crashing (`SIGILL`) on legacy SSE2 processors:
1. **Strict TU1 (`tu1_portable.c`, baseline x86-64):** hosts `cpu_has_avx2_safe()` (`CPUID` leaves 0/1/7 + `XGETBV` `XCR0[2:1]`), scalar fallback, and cached/uncached dispatchers — statically audited at **`0 VEX / 0 EVEX / 0 FP / 0 DIV`** across all 4 symbols.
2. **Isolated TU2 (`tu2_avx2.c`, `/arch:AVX2` / `-mavx2`):** hosts the AVX2 kernel (`38 VEX`) plus a deliberate anti-pattern (`sad_u8_tainted_single_tu_fallback`) proving the compiler silently injects **`28 VEX` instructions** into pure scalar C code inside an AVX2 unit.
3. **Zero-Overhead Cached Dispatch (`ABBA r=15`, `256 KiB` SAD, parity `22415802`):** cached TU1->TU2 dispatch matches direct AVX2 (`121.64 GB/s`, `36.25x`), whereas uncached `CPUID` loses `+2.106 us` (`+48.7%`).

## Quick Reproduction

### Linux / macOS (GCC or Clang)
```bash
make test
```

### Windows (MSVC x64 Developer Command Prompt)
```bat
build_msvc.bat
```

## Reference Results (`MSVC 19.50 x64 /O2`, `N = 262,144 B`, `r = 15` ABBA)

| Execution Path | VEX Insns | Median (`us`) | Bandwidth | Speedup | Dispatch Overhead |
| :--- | :---: | :---: | :---: | :---: | :---: |
| `TU1_SCALAR` (`tu1_portable.obj`) | **`0`** | `158.92` | `3.30 GB/s` | `1.00x` | baseline |
| `TU2_AVX2_DIRECT` (`tu2_avx2.obj`) | `38` | `4.32` | `121.41 GB/s` | `36.52x` | reference |
| **`TU1_CACHED_DISP` (Recommended)** | **`0` in TU1** | **`4.31`** | **`121.64 GB/s`** | **`36.25x`** | **`-0.008 us` (zero)** |
| `TU1_UNCACHED_CPUID` (Per-call CPUID) | **`0` in TU1** | `6.42` | `81.62 GB/s` | `24.69x` | **`+2.106 us` (`+48.7%`)** |
| `sad_u8_tainted_single_tu_fallback` | **`28` (LEAK!)** | --- | --- | --- | **`SIGILL` on SSE2** |

## Companion Papers & Provenance

- **Bilingual Preprints (`CC BY 4.0`):** [`paper/ZND-08_Multi_TU_Isolation_CPUID_AVX2_C17_EN.pdf`](paper/ZND-08_Multi_TU_Isolation_CPUID_AVX2_C17_EN.pdf) (`EN`) · [`paper/ZND-08_Isolamento_Multi_TU_CPUID_AVX2_C17_PT-BR.pdf`](paper/ZND-08_Isolamento_Multi_TU_CPUID_AVX2_C17_PT-BR.pdf) (`PT-BR`).
- **Prior-Art Anchoring (Bitcoin Block `#980431`):** Independent Bitcoin mainnet timestamping via RegistrarObra in [`proof/registrarobra/`](proof/registrarobra/README.md) (`TX 649e5a3540511b4a08b392751b2f48c07128f000c3e2c7defbe2efbcd43c861f` — 8-language certificates + `.ots` OpenTimestamps proofs).

## Methodology Note

*AI-Accelerated Research:* Conception, architecture, experimental hypotheses, engineering decisions, and full accountability belong to the human author (R. Morbeck, Merun Labs). AI coding and editorial assistants were used to accelerate drafting, typesetting, and bilingual editing; all benchmarks, disassembly audits, and formal proofs were executed deterministically on real hardware and are independently reproducible with the build/test scripts above.

## License

Code is released under the **MIT License** (`LICENSE`). Accompanying bilingual preprints (`EN` and `PT-BR`) in `paper/` and on Zenodo are licensed under **CC BY 4.0**.

## v1.2.0 Dual-Silicon Update (ACM/USENIX AE Guidelines)
- **Bare-Metal Linux v1.2 Verification ([`results/linux_arrow_lake_v12.txt`](results/linux_arrow_lake_v12.txt) + [`results/tu1_portable_gcc.asm`](results/tu1_portable_gcc.asm)):** `tu1_portable.o` certified **`0 VEX / 0 YMM`** (`4/4 PASS`, `0.41 ms`); cached dispatch **`97.56 GB/s`** (`6.66×`, `-0.037 µs` overhead) vs. uncached `CPUID` (`5.59×`, `+0.982 µs`).
