/*
 * multi-tu-cpuid-c17 — Reference Artifact for ZND-08 (TU2: Isolated AVX2 Kernel)
 * Compiled WITH /arch:AVX2 (MSVC) or -mavx2 (GCC/Clang), strictly separated from TU1.
 */
#include <stdint.h>
#include <stddef.h>
#include <immintrin.h>
#include "multi_tu.h"

#ifdef _MSC_VER
#define NOINLINE __declspec(noinline)
#else
#define NOINLINE __attribute__((noinline))
#endif

/* Isolated AVX2 vpsadbw kernel in TU2 (bit-exact with scalar TU1) */
NOINLINE uint64_t sad_u8_avx2_tu2(const uint8_t *a, const uint8_t *b, size_t n) {
    __m256i acc = _mm256_setzero_si256();
    size_t i = 0;
    for (; i + 32u <= n; i += 32u) {
        __m256i va = _mm256_loadu_si256((const __m256i *)(a + i));
        __m256i vb = _mm256_loadu_si256((const __m256i *)(b + i));
        __m256i sad = _mm256_sad_epu8(va, vb);
        acc = _mm256_add_epi64(acc, sad);
    }
    uint64_t lanes[4];
    _mm256_storeu_si256((__m256i *)lanes, acc);
    uint64_t sum = lanes[0] + lanes[1] + lanes[2] + lanes[3];
    for (; i < n; i++) {
        int32_t d = (int32_t)a[i] - (int32_t)b[i];
        int32_t mask = d >> 31;
        sum += (uint64_t)(uint32_t)((d ^ mask) - mask);
    }
    return sum;
}

/*
 * ANTI-PATTERN DEMONSTRATION (compiled inside an /arch:AVX2 TU!):
 * Even though this "scalar fallback" loop uses zero AVX2 intrinsics,
 * compiling the dispatcher in the same TU as /arch:AVX2 allows the compiler
 * to auto-vectorize or emit VEX-encoded instructions (vpxor/vpaddq/vmovdqu)
 * BEFORE the runtime CPUID check ever executes -> SIGILL on pre-AVX2 CPUs!
 */
NOINLINE uint64_t sad_u8_tainted_single_tu_fallback(const uint8_t *a, const uint8_t *b, size_t n, int use_avx2) {
    if (use_avx2) {
        return sad_u8_avx2_tu2(a, b, n);
    }
    uint64_t sum = 0;
    for (size_t i = 0; i < n; i++) {
        int32_t d = (int32_t)a[i] - (int32_t)b[i];
        int32_t mask = d >> 31;
        sum += (uint64_t)(uint32_t)((d ^ mask) - mask);
    }
    return sum;
}
