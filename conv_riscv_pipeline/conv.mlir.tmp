#map = affine_map<(d0, d1) -> (d0 * 3 + d1)>
#map1 = affine_map<(d0, d1, d2) -> (d0 * 9 + d1 * 3 + d2)>
#map2 = affine_map<(d0, d1) -> (d0 + d1)>
module attributes {llvm.data_layout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128", llvm.target_triple = "x86_64-unknown-linux-gnu", "onnx-mlir.compile_options" = "--EmitMLIR conv.onnx -o conv.mlir", "onnx-mlir.compiler_version" = "onnx-mlir version 0.5.1 (0c44108f)", "onnx-mlir.op_stats" = "{\0A  \22func.return.4D\22 : 1,\0A  \22onnx.Constant\22 : 4,\0A  \22onnx.Gemm.2D.2D.2D\22 : 1,\0A  \22onnx.Im2Col.4D\22 : 1,\0A  \22onnx.Reshape.2D.1D\22 : 1,\0A  \22onnx.Reshape.3D.1D\22 : 1\0A}\0A", "onnx-mlir.symbol-postfix" = "conv.mlir"} {
  func.func @main_graph(%arg0: memref<1x1x5x5xf32> {onnx.name = "input"}) -> (memref<1x1x3x3xf32> {onnx.name = "output"}) attributes {llvm.emit_c_interface} {
    %cst = arith.constant 0.000000e+00 : f32
    %c5 = arith.constant 5 : index
    %c0 = arith.constant 0 : index
    %0 = "krnl.global"() <{name = "constant_2", shape = [1, 1], value = dense<-0.0381191596> : tensor<1x1xf32>}> : () -> memref<1x1xf32>
    %1 = "krnl.global"() <{name = "constant_3", shape = [1, 9], value = dense<[[0.202176064, -0.18790552, 0.00808012485, -0.236834615, -0.164772794, 0.171871305, 0.109434687, 0.0207172241, 0.195476979]]> : tensor<1x9xf32>}> : () -> memref<1x9xf32>
    %alloc = memref.alloc() {alignment = 16 : i64} : memref<1x9x9xf32>
    affine.for %arg1 = 0 to 1 {
      affine.for %arg2 = 0 to 3 {
        affine.for %arg3 = 0 to 3 {
          affine.for %arg4 = 0 to 1 {
            affine.for %arg5 = 0 to 3 {
              affine.for %arg6 = 0 to 3 {
                %2 = affine.apply #map(%arg2, %arg3)
                %3 = affine.apply #map1(%arg4, %arg5, %arg6)
                %4 = affine.apply #map2(%arg2, %arg5)
                %5 = affine.apply #map2(%arg3, %arg6)
                %6 = arith.cmpi sge, %4, %c0 : index
                %7 = arith.cmpi slt, %4, %c5 : index
                %8 = arith.andi %6, %7 : i1
                %9 = arith.cmpi sge, %5, %c0 : index
                %10 = arith.cmpi slt, %5, %c5 : index
                %11 = arith.andi %9, %10 : i1
                %12 = arith.andi %8, %11 : i1
                %13 = arith.select %12, %4, %c0 : index
                %14 = arith.select %12, %5, %c0 : index
                %15 = memref.load %arg0[%arg1, %arg4, %13, %14] : memref<1x1x5x5xf32>
                %16 = arith.select %12, %15, %cst : f32
                affine.store %16, %alloc[%arg1, %3, %2] : memref<1x9x9xf32>
              }
            }
          }
        }
      }
    }
    %reinterpret_cast = memref.reinterpret_cast %alloc to offset: [0], sizes: [9, 9], strides: [9, 1] : memref<1x9x9xf32> to memref<9x9xf32>
    %alloc_0 = memref.alloc() {alignment = 128 : i64} : memref<1x9xf32>
    affine.for %arg1 = 0 to 1 {
      affine.for %arg2 = 0 to 9 {
        %alloca = memref.alloca() : memref<f32>
        affine.store %cst, %alloca[] : memref<f32>
        affine.for %arg3 = 0 to 9 {
          %5 = affine.load %1[%arg1, %arg3] : memref<1x9xf32>
          %6 = affine.load %reinterpret_cast[%arg3, %arg2] : memref<9x9xf32>
          %7 = arith.mulf %5, %6 : f32
          %8 = affine.load %alloca[] : memref<f32>
          %9 = arith.addf %7, %8 : f32
          affine.store %9, %alloca[] : memref<f32>
        }
        %2 = affine.load %alloca[] : memref<f32>
        %3 = affine.load %0[%c0, %c0] : memref<1x1xf32>
        %4 = arith.addf %2, %3 : f32
        affine.store %4, %alloc_0[%arg1, %arg2] : memref<1x9xf32>
      }
    }
    %reinterpret_cast_1 = memref.reinterpret_cast %alloc_0 to offset: [0], sizes: [1, 1, 3, 3], strides: [9, 9, 3, 1] : memref<1x9xf32> to memref<1x1x3x3xf32>
    return %reinterpret_cast_1 : memref<1x1x3x3xf32>
  }
  "krnl.entry_point"() {func = @main_graph, numInputs = 1 : i32, numOutputs = 1 : i32, signature = "[    { \22type\22 : \22f32\22 , \22dims\22 : [1 , 1 , 5 , 5] , \22name\22 : \22input\22 }\0A\0A]\00@[   { \22type\22 : \22f32\22 , \22dims\22 : [1 , 1 , 3 , 3] , \22name\22 : \22output\22 }\0A\0A]\00"} : () -> ()
}
