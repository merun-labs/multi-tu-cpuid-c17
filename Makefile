CC ?= cc
CFLAGS_BASE ?= -O2 -std=c17 -Wall -Wextra
CFLAGS_AVX2 ?= -O2 -std=c17 -Wall -Wextra -mavx2

all: multi_tu_bench

tu1_portable.o: tu1_portable.c multi_tu.h
	$(CC) $(CFLAGS_BASE) -c tu1_portable.c -o tu1_portable.o

tu2_avx2.o: tu2_avx2.c multi_tu.h
	$(CC) $(CFLAGS_AVX2) -c tu2_avx2.c -o tu2_avx2.o

multi_tu_bench.o: multi_tu_bench.c multi_tu.h
	$(CC) $(CFLAGS_BASE) -c multi_tu_bench.c -o multi_tu_bench.o

multi_tu_bench: tu1_portable.o tu2_avx2.o multi_tu_bench.o
	$(CC) tu1_portable.o tu2_avx2.o multi_tu_bench.o -o multi_tu_bench

test: multi_tu_bench
	./multi_tu_bench

clean:
	rm -f *.o *.obj multi_tu_bench multi_tu_bench.exe

.PHONY: all test clean
