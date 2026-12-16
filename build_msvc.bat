@echo off
cl /nologo /c /O2 /std:c17 /W4 tu1_portable.c
if errorlevel 1 exit /b 1
cl /nologo /c /O2 /std:c17 /W4 /arch:AVX2 tu2_avx2.c
if errorlevel 1 exit /b 1
cl /nologo /c /O2 /std:c17 /W4 multi_tu_bench.c
if errorlevel 1 exit /b 1
link /nologo tu1_portable.obj tu2_avx2.obj multi_tu_bench.obj /OUT:multi_tu_bench.exe
if errorlevel 1 exit /b 1
multi_tu_bench.exe
