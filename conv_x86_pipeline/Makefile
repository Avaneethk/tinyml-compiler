ONNX_MLIR_BUILD = /wrk/onnx-mlir/build/Release
LLVM_BUILD      = /wrk/llvm-project/build

ONNX_MLIR       = $(ONNX_MLIR_BUILD)/bin/onnx-mlir
ONNX_OPT        = $(ONNX_MLIR_BUILD)/bin/onnx-mlir-opt
MLIR_TRANSLATE  = $(LLVM_BUILD)/bin/mlir-translate
OPT             = $(LLVM_BUILD)/bin/opt
LLC             = $(LLVM_BUILD)/bin/llc

CRUNTIME_LIB    = $(ONNX_MLIR_BUILD)/lib/libcruntime.a

.PHONY: all clean run

all: conv.x86

run:
	./conv.x86

conv.onnx: conv.py
	python conv.py

conv.mlir: conv.onnx
	$(ONNX_MLIR) --EmitMLIR conv.onnx -o conv.mlir
	mv conv.mlir.onnx.mlir conv.mlir

conv_llvm.mlir: conv.mlir
	$(ONNX_OPT) conv.mlir \
		--canonicalize \
		--convert-onnx-to-krnl \
		--lower-affine \
		--convert-krnl-to-llvm \
		--reconcile-unrealized-casts \
		-o conv_llvm.mlir

conv.ll: conv_llvm.mlir
	$(MLIR_TRANSLATE) --mlir-to-llvmir conv_llvm.mlir -o conv.ll

conv_opt.ll: conv.ll
	$(OPT) -S \
		-passes=mem2reg,loop-unroll,instcombine \
		conv.ll \
		-o conv_opt.ll

conv.o: conv_opt.ll
	$(LLC) \
		-O3 \
		-mtriple=x86_64-pc-linux-gnu \
		-mcpu=native \
		-filetype=obj \
		conv_opt.ll \
		-o conv.o

driver.o: driver.c
	clang -I"/wrk/onnx-mlir/include" \
		-c driver.c \
		-o driver.o

conv.x86: conv.o driver.o
	clang -no-pie \
		conv.o \
		driver.o \
		$(CRUNTIME_LIB) \
		-lm \
		-lpthread \
		-o conv.x86

clean:
	rm -f \
		conv.onnx \
		conv.mlir \
		conv_llvm.mlir \
		conv.ll \
		conv_opt.ll \
		conv.o \
		driver.o \
		conv.x86