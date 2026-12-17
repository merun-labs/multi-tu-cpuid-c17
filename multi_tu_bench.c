#ifndef _GNU_SOURCE
#define _GNU_SOURCE
#endif
#ifndef _POSIX_C_SOURCE
#define _POSIX_C_SOURCE 200809L
#endif
/*
 * multi-tu-cpuid-c17 — Benchmark Harness for ZND-08 (compiled in TU1 without /arch:AVX2)
 */
#include <stdint.h>
#include <stddef.h>
#include <stdio.h>
#include <stdlib.h>
#include "multi_tu.h"

#ifdef _WIN32
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
static double now_us(void) {
    static LARGE_INTEGER freq = {0};
    LARGE_INTEGER t;
    if (freq.QuadPart == 0) QueryPerformanceFrequency(&freq);
    QueryPerformanceCounter(&t);
    return (double)t.QuadPart * 1e6 / (double)freq.QuadPart;
}
#else
#include <time.h>
static double now_us(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (double)ts.tv_sec * 1e6 + (double)ts.tv_nsec * 1e-3;
}
#endif

static int cmp_dbl(const void *a, const void *b) {
    double da = *(const double *)a, db = *(const double *)b;
    return (da > db) - (da < db);
}

static void calc_stat(double *v, int n, double *med, double *riqr) {
    qsort(v, (size_t)n, sizeof(double), cmp_dbl);
    *med = (n & 1) ? v[n / 2] : 0.5 * (v[n / 2 - 1] + v[n / 2]);
    *riqr = (*med > 0.0) ? ((v[(3 * n) / 4] - v[n / 4]) / *med) * 100.0 : 0.0;
}

int main(void) {
    const size_t N = 262144u; /* 256 KiB */
    uint8_t *a = (uint8_t *)malloc(N);
    uint8_t *b = (uint8_t *)malloc(N);
    if (!a || !b) return 2;

    uint32_t s = 0x20261216u;
    for (size_t i = 0; i < N; i++) {
        s = s * 1664525u + 1013904223u;
        a[i] = (uint8_t)(s >> 24);
        s = s * 1664525u + 1013904223u;
        b[i] = (uint8_t)(s >> 24);
    }

    int has_avx2 = cpu_has_avx2_safe();
    uint64_t r_sc = sad_u8_scalar_tu1(a, b, N);
    uint64_t r_dp = sad_u8_dispatch_safe(a, b, N, 0);
    uint64_t r_ta = has_avx2 ? sad_u8_tainted_single_tu_fallback(a, b, N, 0) : r_sc;
    if (r_sc != r_dp || r_sc != r_ta) {
        fprintf(stderr, "PARITY FAIL: sc=%llu dp=%llu ta=%llu\n",
                (unsigned long long)r_sc, (unsigned long long)r_dp, (unsigned long long)r_ta);
        return 1;
    }
    printf("PARITY_OK: has_avx2=%d sad=%llu (N=%zu bytes)\n", has_avx2, (unsigned long long)r_sc, N);
    if (!has_avx2) {
        printf("LEGACY_CPU_SAFE: AVX2 unavailable; TU1 scalar fallback verified with zero VEX execution.\n");
        free(a); free(b);
        return 0;
    }

    /* ABBA r=15: TU1 Scalar vs TU2 AVX2 Direct vs Cached Dispatch vs Uncached CPUID Dispatch */
    const int ROUNDS = 15;
    const int ITERS = 400;
    double ts[30], ta[30], tc[30], td[30], ratios[15], ratios_cached[15], ratios_disp[15];
    uint64_t sink = 0;

    /* Warmup */
    for (int w = 0; w < 50; w++) {
        sink ^= sad_u8_scalar_tu1(a, b, N);
        sink ^= sad_u8_dispatch_cached(a, b, N);
    }

    int idx = 0;
    for (int r = 0; r < ROUNDS; r++) {
        double t0 = now_us();
        for (int i = 0; i < ITERS; i++) sink ^= sad_u8_scalar_tu1(a, b, N);
        double s1 = (now_us() - t0) / (double)ITERS;

        t0 = now_us();
        for (int i = 0; i < ITERS; i++) sink ^= sad_u8_avx2_tu2(a, b, N);
        double v1 = (now_us() - t0) / (double)ITERS;

        t0 = now_us();
        for (int i = 0; i < ITERS; i++) sink ^= sad_u8_dispatch_cached(a, b, N);
        double c1 = (now_us() - t0) / (double)ITERS;

        t0 = now_us();
        for (int i = 0; i < ITERS; i++) sink ^= sad_u8_dispatch_safe(a, b, N, 0);
        double d1 = (now_us() - t0) / (double)ITERS;

        t0 = now_us();
        for (int i = 0; i < ITERS; i++) sink ^= sad_u8_dispatch_safe(a, b, N, 0);
        double d2 = (now_us() - t0) / (double)ITERS;

        t0 = now_us();
        for (int i = 0; i < ITERS; i++) sink ^= sad_u8_dispatch_cached(a, b, N);
        double c2 = (now_us() - t0) / (double)ITERS;

        t0 = now_us();
        for (int i = 0; i < ITERS; i++) sink ^= sad_u8_avx2_tu2(a, b, N);
        double v2 = (now_us() - t0) / (double)ITERS;

        t0 = now_us();
        for (int i = 0; i < ITERS; i++) sink ^= sad_u8_scalar_tu1(a, b, N);
        double s2 = (now_us() - t0) / (double)ITERS;

        ts[idx] = s1; ta[idx] = v1; tc[idx] = c1; td[idx] = d1; idx++;
        ts[idx] = s2; ta[idx] = v2; tc[idx] = c2; td[idx] = d2; idx++;
        double ms_r = 0.5 * (s1 + s2);
        ratios[r]        = ms_r / (0.5 * (v1 + v2));
        ratios_cached[r] = ms_r / (0.5 * (c1 + c2));
        ratios_disp[r]   = ms_r / (0.5 * (d1 + d2));
    }

    double ms, rs, mv, rv, mc, rc, md, rd, msp, rsp, mspc, rspc, mspd, rspd;
    calc_stat(ts, 30, &ms, &rs);
    calc_stat(ta, 30, &mv, &rv);
    calc_stat(tc, 30, &mc, &rc);
    calc_stat(td, 30, &md, &rd);
    calc_stat(ratios, ROUNDS, &msp, &rsp);
    calc_stat(ratios_cached, ROUNDS, &mspc, &rspc);
    calc_stat(ratios_disp, ROUNDS, &mspd, &rspd);

    printf("TU1_SCALAR      : median=%7.2f us (rIQR=%4.2f%%) | BW=%6.2f GB/s\n", ms, rs, ((double)N * 2.0) / (ms * 1e3));
    printf("TU2_AVX2_DIRECT : median=%7.2f us (rIQR=%4.2f%%) | BW=%6.2f GB/s | speedup=%5.2fx (rIQR=%4.2f%%)\n",
           mv, rv, ((double)N * 2.0) / (mv * 1e3), msp, rsp);
    printf("TU1_CACHED_DISP : median=%7.2f us (rIQR=%4.2f%%) | BW=%6.2f GB/s | speedup=%5.2fx (rIQR=%4.2f%%, overhead=%+.3f us)\n",
           mc, rc, ((double)N * 2.0) / (mc * 1e3), mspc, rspc, mc - mv);
    printf("TU1_UNCACHED_CP : median=%7.2f us (rIQR=%4.2f%%) | BW=%6.2f GB/s | speedup=%5.2fx (overhead=%+.3f us)\n",
           md, rd, ((double)N * 2.0) / (md * 1e3), mspd, md - mv);
    printf("SINK=%llu\n", (unsigned long long)sink);
    free(a); free(b);
    return 0;
}
