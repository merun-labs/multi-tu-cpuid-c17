/*
 * multi-tu-cpuid-c17 — Reference Artifact for ZND-08 (TU1: Strictly Portable 0-VEX)
 * Author: R. Morbeck (Merun Labs, Brasilia, DF, Brazil) | ORCID: 0009-0009-8291-4263
 * License: MIT
 */
#include <stdint.h>
#include <stddef.h>
#include "multi_tu.h"

#ifdef _MSC_VER
#include <intrin.h>
#define NOINLINE __declspec(noinline)
#else
#include <cpuid.h>
#define NOINLINE __attribute__((noinline))
#endif

/* Safe runtime AVX2 + OSXSAVE CPUID detection (compiled WITHOUT /arch:AVX2!) */
NOINLINE int cpu_has_avx2_safe(void) {
#ifdef _MSC_VER
    int regs[4] = {0, 0, 0, 0};
    __cpuid(regs, 0);
    if (regs[0] < 7) return 0;
    __cpuid(regs, 1);
    int osxsave = (regs[2] & (1 << 27)) != 0;
    int avx     = (regs[2] & (1 << 28)) != 0;
    if (!osxsave || !avx) return 0;
    unsigned long long xcr0 = _xgetbv(0);
    if ((xcr0 & 0x6ull) != 0x6ull) return 0;
    __cpuidex(regs, 7, 0);
    return (regs[1] & (1 << 5)) != 0 ? 1 : 0;
#else
    unsigned int eax = 0, ebx = 0, ecx = 0, edx = 0;
    if (!__get_cpuid(0, &eax, &ebx, &ecx, &edx) || eax < 7u) return 0;
    __get_cpuid(1, &eax, &ebx, &ecx, &edx);
    if (((ecx & (1u << 27)) == 0u) || ((ecx & (1u << 28)) == 0u)) return 0;
    unsigned int xlo = 0, xhi = 0;
    __asm__ volatile("xgetbv" : "=a"(xlo), "=d"(xhi) : "c"(0));
    if ((xlo & 0x6u) != 0x6u) return 0;
    __get_cpuid_count(7, 0, &eax, &ebx, &ecx, &edx);
    return (ebx & (1u << 5)) ? 1 : 0;
#endif
}

/* Strictly portable scalar integer SAD (Sum of Absolute Differences) in TU1 */
NOINLINE uint64_t sad_u8_scalar_tu1(const uint8_t *a, const uint8_t *b, size_t n) {
    uint64_t sum = 0;
    for (size_t i = 0; i < n; i++) {
        int32_t d = (int32_t)a[i] - (int32_t)b[i];
        int32_t mask = d >> 31;
        sum += (uint64_t)(uint32_t)((d ^ mask) - mask);
    }
    return sum;
}

/* Safe TU1 dispatcher: calls TU2 ONLY after runtime CPUID check passes */
NOINLINE uint64_t sad_u8_dispatch_safe(const uint8_t *a, const uint8_t *b, size_t n, int force_scalar) {
    if (!force_scalar && cpu_has_avx2_safe()) {
        return sad_u8_avx2_tu2(a, b, n);
    }
    return sad_u8_scalar_tu1(a, b, n);
}

/* Cached TU1 dispatcher: amortizes serializing CPUID instruction once per process */
NOINLINE uint64_t sad_u8_dispatch_cached(const uint8_t *a, const uint8_t *b, size_t n) {
    static int cached_avx2 = -1;
    if (cached_avx2 < 0) {
        cached_avx2 = cpu_has_avx2_safe();
    }
    return cached_avx2 ? sad_u8_avx2_tu2(a, b, n) : sad_u8_scalar_tu1(a, b, n);
}
