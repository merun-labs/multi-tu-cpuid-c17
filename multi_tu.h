#ifndef MULTI_TU_H
#define MULTI_TU_H
#include <stdint.h>
#include <stddef.h>

int cpu_has_avx2_safe(void);
uint64_t sad_u8_scalar_tu1(const uint8_t *a, const uint8_t *b, size_t n);
uint64_t sad_u8_avx2_tu2(const uint8_t *a, const uint8_t *b, size_t n);
uint64_t sad_u8_dispatch_safe(const uint8_t *a, const uint8_t *b, size_t n, int force_scalar);
uint64_t sad_u8_dispatch_cached(const uint8_t *a, const uint8_t *b, size_t n);
uint64_t sad_u8_tainted_single_tu_fallback(const uint8_t *a, const uint8_t *b, size_t n, int use_avx2);

#endif
