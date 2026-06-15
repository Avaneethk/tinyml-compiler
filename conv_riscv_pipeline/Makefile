ONNX_MLIR_BUILD = /wrk/onnx-mlir/build/Release
LLVM_BUILD      = /wrk/llvm-project/build-riscv

ONNX_MLIR       = $(ONNX_MLIR_BUILD)/bin/onnx-mlir
ONNX_OPT        = $(ONNX_MLIR_BUILD)/bin/onnx-mlir-opt
MLIR_TRANSLATE  = $(LLVM_BUILD)/bin/mlir-translate
OPT             = $(LLVM_BUILD)/bin/opt
LLC             = $(LLVM_BUILD)/bin/llc

CRUNTIME_LIB    = $(ONNX_MLIR_BUILD)/lib/libcruntime.a
RISCV_CC        = riscv64-linux-gnu-gcc

.PHONY: all clean

all: conv.riscv

conv.onnx: conv.py
	python conv.py

conv.mlir: conv.onnx
	$(ONNX_MLIR) --EmitMLIR conv.onnx -o conv.mlir
	mv conv.mlir.onnx.mlir conv.mlir

conv_llvm.mlir: conv.mlir
	$(ONNX_OPT) conv.mlir --canonicalize --convert-onnx-to-krnl \
        --lower-affine --convert-krnl-to-llvm -o conv_llvm.mlir

#conv.ll: conv_llvm.mlir
#	$(MLIR_TRANSLATE) --mlir-to-llvmir conv_llvm.mlir -o conv_llvm.ll 

conv.ll: conv_llvm.mlir
	$(MLIR_TRANSLATE) --mlir-to-llvmir conv_llvm.mlir | sed 's/x86_64-unknown-linux-gnu/riscv64-unknown-elf/' > conv.ll

conv_opt.ll: conv.ll
	$(OPT) -passes=mem2reg,loop-unroll,instcombine conv.ll -o conv_opt.ll

conv.o: conv_opt.ll
	$(LLC) -march=riscv64 -mtriple=riscv64-unknown-elf -filetype=obj conv_opt.ll -o conv.o

driver.o: driver.c
	$(RISCV_CC) -I"/wrk/onnx-mlir/include" -c driver.c -o driver.o

conv.riscv: conv.o driver.o
	$(RISCV_CC) -no-pie conv.o driver.o $(CRUNTIME_LIB) -o conv.riscv

clean:
	rm -f conv.onnx conv.mlir conv_llvm.mlir conv.ll conv_opt.ll conv.o driver.o conv.riscv
