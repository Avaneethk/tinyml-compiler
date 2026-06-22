ONNX_MLIR_BUILD = /wrk/onnx-mlir/build-x86/Release
LLVM_BUILD      = /wrk/llvm-project/build

ONNX_MLIR      = $(ONNX_MLIR_BUILD)/bin/onnx-mlir
ONNX_OPT       = $(ONNX_MLIR_BUILD)/bin/onnx-mlir-opt
MLIR_TRANSLATE = $(LLVM_BUILD)/bin/mlir-translate
OPT            = $(LLVM_BUILD)/bin/opt
LLC            = $(LLVM_BUILD)/bin/llc

CRUNTIME_LIB   = $(ONNX_MLIR_BUILD)/lib/libcruntime.a

CFLAGS = -I/wrk/onnx-mlir/include -g
LDFLAGS = -no-pie $(CRUNTIME_LIB) -lm -lpthread

.PHONY: all run clean debug

###########################################################
# Default Target
###########################################################

all: resnet18.x86

###########################################################
# Run
###########################################################

run: resnet18.x86
	./resnet18.x86

debug: resnet18.x86
	gdb ./resnet18.x86

###########################################################
# Generate ONNX model
###########################################################

resnet18.onnx: resnet.py
	python3 resnet.py

###########################################################
# Emit ONNX MLIR
###########################################################

resnet18.mlir: resnet18.onnx
	$(ONNX_MLIR) --EmitMLIR -O3 resnet18.onnx -o resnet18.mlir
	mv resnet18.mlir.onnx.mlir resnet18.mlir

###########################################################
# Lower ONNX -> KRNL -> LLVM MLIR
###########################################################

resnet18_llvm.mlir: resnet18.mlir
	$(ONNX_OPT) \
		resnet18.mlir \
		--canonicalize \
		--convert-onnx-to-krnl \
		--lower-affine \
		--convert-krnl-to-llvm \
		--reconcile-unrealized-casts \
		-o resnet18_llvm.mlir

###########################################################
# LLVM MLIR -> LLVM IR
###########################################################

resnet18.ll: resnet18_llvm.mlir
	$(MLIR_TRANSLATE)  \
		--mlir-to-llvmir \
		resnet18_llvm.mlir \
		-o resnet18.ll

###########################################################
# LLVM Optimization
###########################################################

resnet18_opt.ll: resnet18.ll
	$(OPT) \
		-S \
		-passes=mem2reg,loop-unroll,instcombine \
		resnet18.ll \
		-o resnet18_opt.ll

###########################################################
# LLVM IR -> Object File
###########################################################

resnet18.o: resnet18_opt.ll
	$(LLC) \
		-O3 \
		-mtriple=x86_64-pc-linux-gnu \
		-mcpu=native \
		-filetype=obj \
		resnet18_opt.ll \
		-o resnet18.o

###########################################################
# Driver
###########################################################

driver.o: driver.cpp
	clang++ \
		$(CFLAGS) \
		-c driver.cpp \
		-o driver.o

###########################################################
# Link
###########################################################

resnet18.x86: resnet18.o driver.o
	clang++ \
		-no-pie \
		resnet18.o \
		driver.o \
		$(CRUNTIME_LIB) \
		-lm \
		-lpthread \
		-o resnet18.x86

###########################################################
# Clean
###########################################################

clean:
	rm -f \
		resnet18.onnx \
		resnet18.mlir \
		resnet18_llvm.mlir \
		resnet18.ll \
		resnet18_opt.ll \
		resnet18.o \
		driver.o \
		resnet18.x86