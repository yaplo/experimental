.PHONY: stage0 stage1 bindings

run: main
	./main

main: main.o
	gcc -no-pie -o main main.o -lraylib -lm -lX11

main.o: stage1
	./yascl prg/test.yap main.o


stage1: stage0 src/** lib/*
	./compiler src/main.yap yascl
	rm compiler

stage0: bindings src/** lib/*
	./bootstrap.py src/main.yap
	fasm build.asm compiler
	chmod +x compiler
	rm build.asm

bindings:
	./tools/binding/gen.py
