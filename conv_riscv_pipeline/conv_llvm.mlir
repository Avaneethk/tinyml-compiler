module attributes {llvm.data_layout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128", llvm.target_triple = "x86_64-unknown-linux-gnu", "onnx-mlir.compile_options" = "--EmitMLIR conv.onnx -o conv.mlir", "onnx-mlir.compiler_version" = "onnx-mlir version 0.5.1 (0c44108f)", "onnx-mlir.op_stats" = "{\0A  \22func.return.4D\22 : 1,\0A  \22onnx.Constant\22 : 4,\0A  \22onnx.Gemm.2D.2D.2D\22 : 1,\0A  \22onnx.Im2Col.4D\22 : 1,\0A  \22onnx.Reshape.2D.1D\22 : 1,\0A  \22onnx.Reshape.3D.1D\22 : 1\0A}\0A", "onnx-mlir.symbol-postfix" = "conv.mlir"} {
  llvm.mlir.global internal constant @om_compilation_info_json_conv.mlir("{\0A\22compiler_version\22: \22onnx-mlir version 0.5.1 (0c44108f)\22,\0A\22compile_options\22: \22--EmitMLIR conv.onnx -o conv.mlir\22,\0A\22op_stats\22: {\0A  \22func.return.4D\22 : 1,\0A  \22onnx.Constant\22 : 4,\0A  \22onnx.Gemm.2D.2D.2D\22 : 1,\0A  \22onnx.Im2Col.4D\22 : 1,\0A  \22onnx.Reshape.2D.1D\22 : 1,\0A  \22onnx.Reshape.3D.1D\22 : 1\0A}\0A}\00") {addr_space = 0 : i32}
  llvm.func @strncmp(!llvm.ptr, !llvm.ptr, i64) -> i32
  llvm.mlir.global external constant @_entry_point_1_conv.mlir("run_main_graph_conv.mlir\00") {addr_space = 0 : i32}
  llvm.mlir.global external constant @_entry_point_1_in_sig_conv.mlir("[    { \22type\22 : \22f32\22 , \22dims\22 : [1 , 1 , 5 , 5] , \22name\22 : \22input\22 }\0A\0A]\00") {addr_space = 0 : i32}
  llvm.mlir.global external constant @_entry_point_1_out_sig_conv.mlir("[   { \22type\22 : \22f32\22 , \22dims\22 : [1 , 1 , 3 , 3] , \22name\22 : \22output\22 }\0A\0A]\00") {addr_space = 0 : i32}
  llvm.mlir.global external constant @_entry_point_0_conv.mlir("run_main_graph\00") {addr_space = 0 : i32}
  llvm.mlir.global external constant @_entry_point_0_in_sig_conv.mlir("[    { \22type\22 : \22f32\22 , \22dims\22 : [1 , 1 , 5 , 5] , \22name\22 : \22input\22 }\0A\0A]\00") {addr_space = 0 : i32}
  llvm.mlir.global external constant @_entry_point_0_out_sig_conv.mlir("[   { \22type\22 : \22f32\22 , \22dims\22 : [1 , 1 , 3 , 3] , \22name\22 : \22output\22 }\0A\0A]\00") {addr_space = 0 : i32}
  llvm.func @omGetExternalConstantAddr(!llvm.ptr, !llvm.ptr, i64)
  llvm.func @omUnloadConstantData(!llvm.ptr, i64) -> i1
  llvm.func @omLoadConstantData(!llvm.ptr, !llvm.ptr, i64, i64) -> i1
  llvm.func @omTensorListGetSize(!llvm.ptr) -> i64
  llvm.func @omTensorPrint(!llvm.ptr, !llvm.ptr)
  llvm.func @omTensorListGetOmtArray(!llvm.ptr) -> !llvm.ptr
  llvm.func @omTensorSetDataType(!llvm.ptr, i64)
  llvm.func @omTensorGetDataType(!llvm.ptr) -> i64
  llvm.func @omTensorGetStrides(!llvm.ptr) -> !llvm.ptr
  llvm.func @omTensorGetShape(!llvm.ptr) -> !llvm.ptr
  llvm.func @omTensorGetRank(!llvm.ptr) -> i64
  llvm.func @omTensorSetDataPtr(!llvm.ptr, i64, !llvm.ptr, !llvm.ptr)
  llvm.func @omTensorGetDataPtr(!llvm.ptr) -> !llvm.ptr
  llvm.func @omTensorDestroy(!llvm.ptr)
  llvm.func @omTensorCreateUntyped(i64) -> !llvm.ptr
  llvm.func @omTensorListCreate(!llvm.ptr, i64) -> !llvm.ptr
  llvm.func @malloc(i64) -> !llvm.ptr
  llvm.mlir.global internal constant @constant_3_conv.mlir(dense<[[0.202176064, -0.18790552, 0.00808012485, -0.236834615, -0.164772794, 0.171871305, 0.109434687, 0.0207172241, 0.195476979]]> : tensor<1x9xf32>) {addr_space = 0 : i32, alignment = 16 : i64} : !llvm.array<1 x array<9 x f32>>
  llvm.mlir.global internal constant @constant_2_conv.mlir(dense<-0.0381191596> : tensor<1x1xf32>) {addr_space = 0 : i32, alignment = 16 : i64} : !llvm.array<1 x array<1 x f32>>
  llvm.func @main_graph_conv.mlir(%arg0: !llvm.ptr, %arg1: !llvm.ptr, %arg2: i64, %arg3: i64, %arg4: i64, %arg5: i64, %arg6: i64, %arg7: i64, %arg8: i64, %arg9: i64, %arg10: i64) -> !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> attributes {llvm.emit_c_interface} {
    %0 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)>
    %1 = llvm.insertvalue %arg0, %0[0] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %2 = llvm.insertvalue %arg1, %1[1] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %3 = llvm.insertvalue %arg2, %2[2] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %4 = llvm.insertvalue %arg3, %3[3, 0] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %5 = llvm.insertvalue %arg7, %4[4, 0] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %6 = llvm.insertvalue %arg4, %5[3, 1] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %7 = llvm.insertvalue %arg8, %6[4, 1] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %8 = llvm.insertvalue %arg5, %7[3, 2] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %9 = llvm.insertvalue %arg9, %8[4, 2] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %10 = llvm.insertvalue %arg6, %9[3, 3] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %11 = llvm.insertvalue %arg10, %10[4, 3] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %12 = llvm.mlir.constant(0.000000e+00 : f32) : f32
    %13 = llvm.mlir.constant(5 : index) : i64
    %14 = llvm.mlir.constant(0 : index) : i64
    %15 = llvm.mlir.addressof @constant_2_conv.mlir : !llvm.ptr
    %16 = llvm.bitcast %15 : !llvm.ptr to !llvm.ptr
    %17 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)>
    %18 = llvm.insertvalue %16, %17[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %19 = llvm.insertvalue %16, %18[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %20 = llvm.mlir.constant(0 : index) : i64
    %21 = llvm.insertvalue %20, %19[2] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %22 = llvm.mlir.constant(1 : index) : i64
    %23 = llvm.insertvalue %22, %21[3, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %24 = llvm.mlir.constant(1 : index) : i64
    %25 = llvm.insertvalue %24, %23[4, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %26 = llvm.mlir.constant(1 : index) : i64
    %27 = llvm.insertvalue %26, %25[3, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %28 = llvm.mlir.constant(1 : index) : i64
    %29 = llvm.insertvalue %28, %27[4, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %30 = llvm.mlir.addressof @constant_3_conv.mlir : !llvm.ptr
    %31 = llvm.bitcast %30 : !llvm.ptr to !llvm.ptr
    %32 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)>
    %33 = llvm.insertvalue %31, %32[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %34 = llvm.insertvalue %31, %33[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %35 = llvm.mlir.constant(0 : index) : i64
    %36 = llvm.insertvalue %35, %34[2] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %37 = llvm.mlir.constant(1 : index) : i64
    %38 = llvm.insertvalue %37, %36[3, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %39 = llvm.mlir.constant(9 : index) : i64
    %40 = llvm.insertvalue %39, %38[4, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %41 = llvm.mlir.constant(9 : index) : i64
    %42 = llvm.insertvalue %41, %40[3, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %43 = llvm.mlir.constant(1 : index) : i64
    %44 = llvm.insertvalue %43, %42[4, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %45 = llvm.mlir.constant(1 : index) : i64
    %46 = llvm.mlir.constant(9 : index) : i64
    %47 = llvm.mlir.constant(9 : index) : i64
    %48 = llvm.mlir.constant(1 : index) : i64
    %49 = llvm.mlir.constant(81 : index) : i64
    %50 = llvm.mlir.constant(81 : index) : i64
    %51 = llvm.mlir.zero : !llvm.ptr
    %52 = llvm.getelementptr %51[%50] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    %53 = llvm.ptrtoint %52 : !llvm.ptr to i64
    %54 = llvm.mlir.constant(16 : index) : i64
    %55 = llvm.add %53, %54 : i64
    %56 = llvm.call @malloc(%55) : (i64) -> !llvm.ptr
    %57 = llvm.ptrtoint %56 : !llvm.ptr to i64
    %58 = llvm.mlir.constant(1 : index) : i64
    %59 = llvm.sub %54, %58 : i64
    %60 = llvm.add %57, %59 : i64
    %61 = llvm.urem %60, %54 : i64
    %62 = llvm.sub %60, %61 : i64
    %63 = llvm.inttoptr %62 : i64 to !llvm.ptr
    %64 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64, array<3 x i64>, array<3 x i64>)>
    %65 = llvm.insertvalue %56, %64[0] : !llvm.struct<(ptr, ptr, i64, array<3 x i64>, array<3 x i64>)> 
    %66 = llvm.insertvalue %63, %65[1] : !llvm.struct<(ptr, ptr, i64, array<3 x i64>, array<3 x i64>)> 
    %67 = llvm.mlir.constant(0 : index) : i64
    %68 = llvm.insertvalue %67, %66[2] : !llvm.struct<(ptr, ptr, i64, array<3 x i64>, array<3 x i64>)> 
    %69 = llvm.insertvalue %45, %68[3, 0] : !llvm.struct<(ptr, ptr, i64, array<3 x i64>, array<3 x i64>)> 
    %70 = llvm.insertvalue %46, %69[3, 1] : !llvm.struct<(ptr, ptr, i64, array<3 x i64>, array<3 x i64>)> 
    %71 = llvm.insertvalue %47, %70[3, 2] : !llvm.struct<(ptr, ptr, i64, array<3 x i64>, array<3 x i64>)> 
    %72 = llvm.insertvalue %49, %71[4, 0] : !llvm.struct<(ptr, ptr, i64, array<3 x i64>, array<3 x i64>)> 
    %73 = llvm.insertvalue %47, %72[4, 1] : !llvm.struct<(ptr, ptr, i64, array<3 x i64>, array<3 x i64>)> 
    %74 = llvm.insertvalue %48, %73[4, 2] : !llvm.struct<(ptr, ptr, i64, array<3 x i64>, array<3 x i64>)> 
    %75 = llvm.mlir.constant(0 : index) : i64
    %76 = llvm.mlir.constant(1 : index) : i64
    %77 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb1(%75 : i64)
  ^bb1(%78: i64):  // 2 preds: ^bb0, ^bb17
    %79 = llvm.icmp "slt" %78, %76 : i64
    llvm.cond_br %79, ^bb2, ^bb18
  ^bb2:  // pred: ^bb1
    %80 = llvm.mlir.constant(0 : index) : i64
    %81 = llvm.mlir.constant(3 : index) : i64
    %82 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb3(%80 : i64)
  ^bb3(%83: i64):  // 2 preds: ^bb2, ^bb16
    %84 = llvm.icmp "slt" %83, %81 : i64
    llvm.cond_br %84, ^bb4, ^bb17
  ^bb4:  // pred: ^bb3
    %85 = llvm.mlir.constant(0 : index) : i64
    %86 = llvm.mlir.constant(3 : index) : i64
    %87 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb5(%85 : i64)
  ^bb5(%88: i64):  // 2 preds: ^bb4, ^bb15
    %89 = llvm.icmp "slt" %88, %86 : i64
    llvm.cond_br %89, ^bb6, ^bb16
  ^bb6:  // pred: ^bb5
    %90 = llvm.mlir.constant(0 : index) : i64
    %91 = llvm.mlir.constant(1 : index) : i64
    %92 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb7(%90 : i64)
  ^bb7(%93: i64):  // 2 preds: ^bb6, ^bb14
    %94 = llvm.icmp "slt" %93, %91 : i64
    llvm.cond_br %94, ^bb8, ^bb15
  ^bb8:  // pred: ^bb7
    %95 = llvm.mlir.constant(0 : index) : i64
    %96 = llvm.mlir.constant(3 : index) : i64
    %97 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb9(%95 : i64)
  ^bb9(%98: i64):  // 2 preds: ^bb8, ^bb13
    %99 = llvm.icmp "slt" %98, %96 : i64
    llvm.cond_br %99, ^bb10, ^bb14
  ^bb10:  // pred: ^bb9
    %100 = llvm.mlir.constant(0 : index) : i64
    %101 = llvm.mlir.constant(3 : index) : i64
    %102 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb11(%100 : i64)
  ^bb11(%103: i64):  // 2 preds: ^bb10, ^bb12
    %104 = llvm.icmp "slt" %103, %101 : i64
    llvm.cond_br %104, ^bb12, ^bb13
  ^bb12:  // pred: ^bb11
    %105 = llvm.add %83, %98 : i64
    %106 = llvm.add %88, %103 : i64
    %107 = llvm.icmp "sge" %105, %14 : i64
    %108 = llvm.icmp "slt" %105, %13 : i64
    %109 = llvm.and %107, %108 : i1
    %110 = llvm.icmp "sge" %106, %14 : i64
    %111 = llvm.icmp "slt" %106, %13 : i64
    %112 = llvm.and %110, %111 : i1
    %113 = llvm.and %109, %112 : i1
    %114 = llvm.select %113, %105, %14 : i1, i64
    %115 = llvm.select %113, %106, %14 : i1, i64
    %116 = llvm.extractvalue %11[1] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %117 = llvm.mlir.constant(25 : index) : i64
    %118 = llvm.mul %78, %117 overflow<nsw, nuw> : i64
    %119 = llvm.mlir.constant(25 : index) : i64
    %120 = llvm.mul %93, %119 overflow<nsw, nuw> : i64
    %121 = llvm.add %118, %120 overflow<nsw, nuw> : i64
    %122 = llvm.mlir.constant(5 : index) : i64
    %123 = llvm.mul %114, %122 overflow<nsw, nuw> : i64
    %124 = llvm.add %121, %123 overflow<nsw, nuw> : i64
    %125 = llvm.add %124, %115 overflow<nsw, nuw> : i64
    %126 = llvm.getelementptr inbounds|nuw %116[%125] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    %127 = llvm.load %126 : !llvm.ptr -> f32
    %128 = llvm.select %113, %127, %12 : i1, f32
    %129 = llvm.mlir.constant(9 : index) : i64
    %130 = llvm.mul %93, %129 overflow<nsw> : i64
    %131 = llvm.mlir.constant(3 : index) : i64
    %132 = llvm.mul %98, %131 overflow<nsw> : i64
    %133 = llvm.add %130, %132 : i64
    %134 = llvm.add %133, %103 : i64
    %135 = llvm.mlir.constant(3 : index) : i64
    %136 = llvm.mul %83, %135 overflow<nsw> : i64
    %137 = llvm.add %136, %88 : i64
    %138 = llvm.extractvalue %74[1] : !llvm.struct<(ptr, ptr, i64, array<3 x i64>, array<3 x i64>)> 
    %139 = llvm.mlir.constant(81 : index) : i64
    %140 = llvm.mul %78, %139 overflow<nsw, nuw> : i64
    %141 = llvm.mlir.constant(9 : index) : i64
    %142 = llvm.mul %134, %141 overflow<nsw, nuw> : i64
    %143 = llvm.add %140, %142 overflow<nsw, nuw> : i64
    %144 = llvm.add %143, %137 overflow<nsw, nuw> : i64
    %145 = llvm.getelementptr inbounds|nuw %138[%144] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    llvm.store %128, %145 : f32, !llvm.ptr
    %146 = llvm.add %103, %102 : i64
    llvm.br ^bb11(%146 : i64)
  ^bb13:  // pred: ^bb11
    %147 = llvm.add %98, %97 : i64
    llvm.br ^bb9(%147 : i64)
  ^bb14:  // pred: ^bb9
    %148 = llvm.add %93, %92 : i64
    llvm.br ^bb7(%148 : i64)
  ^bb15:  // pred: ^bb7
    %149 = llvm.add %88, %87 : i64
    llvm.br ^bb5(%149 : i64)
  ^bb16:  // pred: ^bb5
    %150 = llvm.add %83, %82 : i64
    llvm.br ^bb3(%150 : i64)
  ^bb17:  // pred: ^bb3
    %151 = llvm.add %78, %77 : i64
    llvm.br ^bb1(%151 : i64)
  ^bb18:  // pred: ^bb1
    %152 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)>
    %153 = llvm.extractvalue %74[0] : !llvm.struct<(ptr, ptr, i64, array<3 x i64>, array<3 x i64>)> 
    %154 = llvm.extractvalue %74[1] : !llvm.struct<(ptr, ptr, i64, array<3 x i64>, array<3 x i64>)> 
    %155 = llvm.insertvalue %153, %152[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %156 = llvm.insertvalue %154, %155[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %157 = llvm.mlir.constant(0 : index) : i64
    %158 = llvm.insertvalue %157, %156[2] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %159 = llvm.mlir.constant(9 : index) : i64
    %160 = llvm.insertvalue %159, %158[3, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %161 = llvm.mlir.constant(9 : index) : i64
    %162 = llvm.insertvalue %161, %160[4, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %163 = llvm.mlir.constant(9 : index) : i64
    %164 = llvm.insertvalue %163, %162[3, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %165 = llvm.mlir.constant(1 : index) : i64
    %166 = llvm.insertvalue %165, %164[4, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %167 = llvm.mlir.constant(1 : index) : i64
    %168 = llvm.mlir.constant(9 : index) : i64
    %169 = llvm.mlir.constant(1 : index) : i64
    %170 = llvm.mlir.constant(9 : index) : i64
    %171 = llvm.mlir.zero : !llvm.ptr
    %172 = llvm.getelementptr %171[%170] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    %173 = llvm.ptrtoint %172 : !llvm.ptr to i64
    %174 = llvm.mlir.constant(128 : index) : i64
    %175 = llvm.add %173, %174 : i64
    %176 = llvm.call @malloc(%175) : (i64) -> !llvm.ptr
    %177 = llvm.ptrtoint %176 : !llvm.ptr to i64
    %178 = llvm.mlir.constant(1 : index) : i64
    %179 = llvm.sub %174, %178 : i64
    %180 = llvm.add %177, %179 : i64
    %181 = llvm.urem %180, %174 : i64
    %182 = llvm.sub %180, %181 : i64
    %183 = llvm.inttoptr %182 : i64 to !llvm.ptr
    %184 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)>
    %185 = llvm.insertvalue %176, %184[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %186 = llvm.insertvalue %183, %185[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %187 = llvm.mlir.constant(0 : index) : i64
    %188 = llvm.insertvalue %187, %186[2] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %189 = llvm.insertvalue %167, %188[3, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %190 = llvm.insertvalue %168, %189[3, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %191 = llvm.insertvalue %168, %190[4, 0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %192 = llvm.insertvalue %169, %191[4, 1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %193 = llvm.mlir.constant(0 : index) : i64
    %194 = llvm.mlir.constant(1 : index) : i64
    %195 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb19(%193 : i64)
  ^bb19(%196: i64):  // 2 preds: ^bb18, ^bb26
    %197 = llvm.icmp "slt" %196, %194 : i64
    llvm.cond_br %197, ^bb20, ^bb27
  ^bb20:  // pred: ^bb19
    %198 = llvm.mlir.constant(0 : index) : i64
    %199 = llvm.mlir.constant(9 : index) : i64
    %200 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb21(%198 : i64)
  ^bb21(%201: i64):  // 2 preds: ^bb20, ^bb25
    %202 = llvm.icmp "slt" %201, %199 : i64
    llvm.cond_br %202, ^bb22, ^bb26
  ^bb22:  // pred: ^bb21
    %203 = llvm.mlir.constant(1 : index) : i64
    %204 = llvm.alloca %203 x f32 : (i64) -> !llvm.ptr
    %205 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64)>
    %206 = llvm.insertvalue %204, %205[0] : !llvm.struct<(ptr, ptr, i64)> 
    %207 = llvm.insertvalue %204, %206[1] : !llvm.struct<(ptr, ptr, i64)> 
    %208 = llvm.mlir.constant(0 : index) : i64
    %209 = llvm.insertvalue %208, %207[2] : !llvm.struct<(ptr, ptr, i64)> 
    %210 = llvm.extractvalue %209[1] : !llvm.struct<(ptr, ptr, i64)> 
    llvm.store %12, %210 : f32, !llvm.ptr
    %211 = llvm.mlir.constant(0 : index) : i64
    %212 = llvm.mlir.constant(9 : index) : i64
    %213 = llvm.mlir.constant(1 : index) : i64
    llvm.br ^bb23(%211 : i64)
  ^bb23(%214: i64):  // 2 preds: ^bb22, ^bb24
    %215 = llvm.icmp "slt" %214, %212 : i64
    llvm.cond_br %215, ^bb24, ^bb25
  ^bb24:  // pred: ^bb23
    %216 = llvm.extractvalue %44[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %217 = llvm.mlir.constant(9 : index) : i64
    %218 = llvm.mul %196, %217 overflow<nsw, nuw> : i64
    %219 = llvm.add %218, %214 overflow<nsw, nuw> : i64
    %220 = llvm.getelementptr inbounds|nuw %216[%219] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    %221 = llvm.load %220 : !llvm.ptr -> f32
    %222 = llvm.extractvalue %166[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %223 = llvm.mlir.constant(9 : index) : i64
    %224 = llvm.mul %214, %223 overflow<nsw, nuw> : i64
    %225 = llvm.add %224, %201 overflow<nsw, nuw> : i64
    %226 = llvm.getelementptr inbounds|nuw %222[%225] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    %227 = llvm.load %226 : !llvm.ptr -> f32
    %228 = llvm.fmul %221, %227 : f32
    %229 = llvm.extractvalue %209[1] : !llvm.struct<(ptr, ptr, i64)> 
    %230 = llvm.load %229 : !llvm.ptr -> f32
    %231 = llvm.fadd %228, %230 : f32
    %232 = llvm.extractvalue %209[1] : !llvm.struct<(ptr, ptr, i64)> 
    llvm.store %231, %232 : f32, !llvm.ptr
    %233 = llvm.add %214, %213 : i64
    llvm.br ^bb23(%233 : i64)
  ^bb25:  // pred: ^bb23
    %234 = llvm.extractvalue %209[1] : !llvm.struct<(ptr, ptr, i64)> 
    %235 = llvm.load %234 : !llvm.ptr -> f32
    %236 = llvm.mlir.constant(0 : index) : i64
    %237 = llvm.mlir.constant(0 : index) : i64
    %238 = llvm.extractvalue %29[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %239 = llvm.add %236, %237 overflow<nsw, nuw> : i64
    %240 = llvm.getelementptr inbounds|nuw %238[%239] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    %241 = llvm.load %240 : !llvm.ptr -> f32
    %242 = llvm.fadd %235, %241 : f32
    %243 = llvm.extractvalue %192[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %244 = llvm.mlir.constant(9 : index) : i64
    %245 = llvm.mul %196, %244 overflow<nsw, nuw> : i64
    %246 = llvm.add %245, %201 overflow<nsw, nuw> : i64
    %247 = llvm.getelementptr inbounds|nuw %243[%246] : (!llvm.ptr, i64) -> !llvm.ptr, f32
    llvm.store %242, %247 : f32, !llvm.ptr
    %248 = llvm.add %201, %200 : i64
    llvm.br ^bb21(%248 : i64)
  ^bb26:  // pred: ^bb21
    %249 = llvm.add %196, %195 : i64
    llvm.br ^bb19(%249 : i64)
  ^bb27:  // pred: ^bb19
    %250 = llvm.mlir.poison : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)>
    %251 = llvm.extractvalue %192[0] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %252 = llvm.extractvalue %192[1] : !llvm.struct<(ptr, ptr, i64, array<2 x i64>, array<2 x i64>)> 
    %253 = llvm.insertvalue %251, %250[0] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %254 = llvm.insertvalue %252, %253[1] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %255 = llvm.mlir.constant(0 : index) : i64
    %256 = llvm.insertvalue %255, %254[2] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %257 = llvm.mlir.constant(1 : index) : i64
    %258 = llvm.insertvalue %257, %256[3, 0] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %259 = llvm.mlir.constant(9 : index) : i64
    %260 = llvm.insertvalue %259, %258[4, 0] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %261 = llvm.mlir.constant(1 : index) : i64
    %262 = llvm.insertvalue %261, %260[3, 1] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %263 = llvm.mlir.constant(9 : index) : i64
    %264 = llvm.insertvalue %263, %262[4, 1] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %265 = llvm.mlir.constant(3 : index) : i64
    %266 = llvm.insertvalue %265, %264[3, 2] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %267 = llvm.mlir.constant(3 : index) : i64
    %268 = llvm.insertvalue %267, %266[4, 2] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %269 = llvm.mlir.constant(3 : index) : i64
    %270 = llvm.insertvalue %269, %268[3, 3] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %271 = llvm.mlir.constant(1 : index) : i64
    %272 = llvm.insertvalue %271, %270[4, 3] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    llvm.return %272 : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)>
  }
  llvm.func @_mlir_ciface_main_graph_conv.mlir(%arg0: !llvm.ptr, %arg1: !llvm.ptr) attributes {llvm.emit_c_interface} {
    %0 = llvm.load %arg1 : !llvm.ptr -> !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)>
    %1 = llvm.extractvalue %0[0] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %2 = llvm.extractvalue %0[1] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %3 = llvm.extractvalue %0[2] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %4 = llvm.extractvalue %0[3, 0] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %5 = llvm.extractvalue %0[3, 1] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %6 = llvm.extractvalue %0[3, 2] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %7 = llvm.extractvalue %0[3, 3] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %8 = llvm.extractvalue %0[4, 0] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %9 = llvm.extractvalue %0[4, 1] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %10 = llvm.extractvalue %0[4, 2] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %11 = llvm.extractvalue %0[4, 3] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %12 = llvm.call @main_graph_conv.mlir(%1, %2, %3, %4, %5, %6, %7, %8, %9, %10, %11) : (!llvm.ptr, !llvm.ptr, i64, i64, i64, i64, i64, i64, i64, i64, i64) -> !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)>
    llvm.store %12, %arg0 : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)>, !llvm.ptr
    llvm.return
  }
  llvm.func @run_main_graph_conv.mlir(%arg0: !llvm.ptr) -> !llvm.ptr {
    %0 = llvm.call @omTensorListGetOmtArray(%arg0) : (!llvm.ptr) -> !llvm.ptr
    %1 = llvm.mlir.constant(1 : i64) : i64
    %2 = llvm.alloca %1 x !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> : (i64) -> !llvm.ptr
    %3 = llvm.getelementptr %0[0] : (!llvm.ptr) -> !llvm.ptr, !llvm.ptr
    %4 = llvm.load %3 : !llvm.ptr -> !llvm.ptr
    %5 = llvm.alloca %1 x !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> : (i64) -> !llvm.ptr
    %6 = llvm.mlir.undef : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)>
    %7 = llvm.call @omTensorGetDataPtr(%4) : (!llvm.ptr) -> !llvm.ptr
    %8 = llvm.bitcast %7 : !llvm.ptr to !llvm.ptr
    %9 = llvm.insertvalue %8, %6[0] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %10 = llvm.insertvalue %8, %9[1] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %11 = llvm.mlir.constant(0 : i64) : i64
    %12 = llvm.insertvalue %11, %10[2] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %13 = llvm.call @omTensorGetShape(%4) : (!llvm.ptr) -> !llvm.ptr
    %14 = llvm.call @omTensorGetStrides(%4) : (!llvm.ptr) -> !llvm.ptr
    %15 = llvm.getelementptr %13[0] : (!llvm.ptr) -> !llvm.ptr, i64
    %16 = llvm.load %15 : !llvm.ptr -> i64
    %17 = llvm.insertvalue %16, %12[3, 0] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %18 = llvm.getelementptr %14[0] : (!llvm.ptr) -> !llvm.ptr, i64
    %19 = llvm.load %18 : !llvm.ptr -> i64
    %20 = llvm.insertvalue %19, %17[4, 0] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %21 = llvm.getelementptr %13[1] : (!llvm.ptr) -> !llvm.ptr, i64
    %22 = llvm.load %21 : !llvm.ptr -> i64
    %23 = llvm.insertvalue %22, %20[3, 1] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %24 = llvm.getelementptr %14[1] : (!llvm.ptr) -> !llvm.ptr, i64
    %25 = llvm.load %24 : !llvm.ptr -> i64
    %26 = llvm.insertvalue %25, %23[4, 1] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %27 = llvm.getelementptr %13[2] : (!llvm.ptr) -> !llvm.ptr, i64
    %28 = llvm.load %27 : !llvm.ptr -> i64
    %29 = llvm.insertvalue %28, %26[3, 2] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %30 = llvm.getelementptr %14[2] : (!llvm.ptr) -> !llvm.ptr, i64
    %31 = llvm.load %30 : !llvm.ptr -> i64
    %32 = llvm.insertvalue %31, %29[4, 2] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %33 = llvm.getelementptr %13[3] : (!llvm.ptr) -> !llvm.ptr, i64
    %34 = llvm.load %33 : !llvm.ptr -> i64
    %35 = llvm.insertvalue %34, %32[3, 3] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %36 = llvm.getelementptr %14[3] : (!llvm.ptr) -> !llvm.ptr, i64
    %37 = llvm.load %36 : !llvm.ptr -> i64
    %38 = llvm.insertvalue %37, %35[4, 3] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    llvm.store %38, %5 : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)>, !llvm.ptr
    llvm.call @_mlir_ciface_main_graph_conv.mlir(%2, %5) : (!llvm.ptr, !llvm.ptr) -> ()
    %39 = llvm.load %2 : !llvm.ptr -> !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)>
    %40 = llvm.mlir.constant(1 : i64) : i64
    %41 = llvm.alloca %40 x !llvm.ptr : (i64) -> !llvm.ptr
    %42 = llvm.mlir.constant(4 : i64) : i64
    %43 = llvm.call @omTensorCreateUntyped(%42) : (i64) -> !llvm.ptr
    %44 = llvm.mlir.constant(1 : i64) : i64
    %45 = llvm.extractvalue %39[0] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %46 = llvm.bitcast %45 : !llvm.ptr to !llvm.ptr
    %47 = llvm.extractvalue %39[1] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %48 = llvm.bitcast %47 : !llvm.ptr to !llvm.ptr
    llvm.call @omTensorSetDataPtr(%43, %44, %46, %48) : (!llvm.ptr, i64, !llvm.ptr, !llvm.ptr) -> ()
    %49 = llvm.mlir.constant(1 : i64) : i64
    llvm.call @omTensorSetDataType(%43, %49) : (!llvm.ptr, i64) -> ()
    %50 = llvm.call @omTensorGetShape(%43) : (!llvm.ptr) -> !llvm.ptr
    %51 = llvm.call @omTensorGetStrides(%43) : (!llvm.ptr) -> !llvm.ptr
    %52 = llvm.extractvalue %39[3, 0] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %53 = llvm.getelementptr %50[0] : (!llvm.ptr) -> !llvm.ptr, i64
    llvm.store %52, %53 : i64, !llvm.ptr
    %54 = llvm.extractvalue %39[4, 0] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %55 = llvm.getelementptr %51[0] : (!llvm.ptr) -> !llvm.ptr, i64
    llvm.store %54, %55 : i64, !llvm.ptr
    %56 = llvm.extractvalue %39[3, 1] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %57 = llvm.getelementptr %50[1] : (!llvm.ptr) -> !llvm.ptr, i64
    llvm.store %56, %57 : i64, !llvm.ptr
    %58 = llvm.extractvalue %39[4, 1] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %59 = llvm.getelementptr %51[1] : (!llvm.ptr) -> !llvm.ptr, i64
    llvm.store %58, %59 : i64, !llvm.ptr
    %60 = llvm.extractvalue %39[3, 2] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %61 = llvm.getelementptr %50[2] : (!llvm.ptr) -> !llvm.ptr, i64
    llvm.store %60, %61 : i64, !llvm.ptr
    %62 = llvm.extractvalue %39[4, 2] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %63 = llvm.getelementptr %51[2] : (!llvm.ptr) -> !llvm.ptr, i64
    llvm.store %62, %63 : i64, !llvm.ptr
    %64 = llvm.extractvalue %39[3, 3] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %65 = llvm.getelementptr %50[3] : (!llvm.ptr) -> !llvm.ptr, i64
    llvm.store %64, %65 : i64, !llvm.ptr
    %66 = llvm.extractvalue %39[4, 3] : !llvm.struct<(ptr, ptr, i64, array<4 x i64>, array<4 x i64>)> 
    %67 = llvm.getelementptr %51[3] : (!llvm.ptr) -> !llvm.ptr, i64
    llvm.store %66, %67 : i64, !llvm.ptr
    %68 = llvm.getelementptr %41[0] : (!llvm.ptr) -> !llvm.ptr, !llvm.ptr
    llvm.store %43, %68 : !llvm.ptr, !llvm.ptr
    %69 = llvm.call @omTensorListCreate(%41, %40) : (!llvm.ptr, i64) -> !llvm.ptr
    llvm.return %69 : !llvm.ptr
  }
  llvm.func @run_main_graph(%arg0: !llvm.ptr) -> !llvm.ptr {
    %0 = llvm.call @run_main_graph_conv.mlir(%arg0) : (!llvm.ptr) -> !llvm.ptr
    llvm.return %0 : !llvm.ptr
  }
  llvm.mlir.global internal constant @_entry_point_arrays_conv.mlir() {addr_space = 0 : i32} : !llvm.array<3 x ptr> {
    %0 = llvm.mlir.undef : !llvm.array<3 x ptr>
    %1 = llvm.mlir.addressof @_entry_point_0_conv.mlir : !llvm.ptr
    %2 = llvm.bitcast %1 : !llvm.ptr to !llvm.ptr
    %3 = llvm.insertvalue %2, %0[0] : !llvm.array<3 x ptr> 
    %4 = llvm.mlir.addressof @_entry_point_1_conv.mlir : !llvm.ptr
    %5 = llvm.bitcast %4 : !llvm.ptr to !llvm.ptr
    %6 = llvm.insertvalue %5, %3[1] : !llvm.array<3 x ptr> 
    %7 = llvm.mlir.zero : !llvm.ptr
    %8 = llvm.insertvalue %7, %6[2] : !llvm.array<3 x ptr> 
    llvm.return %8 : !llvm.array<3 x ptr>
  }
  llvm.func @omQueryEntryPoints_conv.mlir(%arg0: !llvm.ptr) -> !llvm.ptr {
    %0 = llvm.mlir.zero : !llvm.ptr
    %1 = llvm.icmp "ne" %arg0, %0 : !llvm.ptr
    llvm.cond_br %1, ^bb1, ^bb2
  ^bb1:  // pred: ^bb0
    %2 = llvm.getelementptr %arg0[0] : (!llvm.ptr) -> !llvm.ptr, i64
    %3 = llvm.mlir.constant(2 : i64) : i64
    llvm.store %3, %2 : i64, !llvm.ptr
    llvm.br ^bb2
  ^bb2:  // 2 preds: ^bb0, ^bb1
    %4 = llvm.mlir.addressof @_entry_point_arrays_conv.mlir : !llvm.ptr
    %5 = llvm.bitcast %4 : !llvm.ptr to !llvm.ptr
    llvm.return %5 : !llvm.ptr
  }
  llvm.func @omQueryEntryPoints(%arg0: !llvm.ptr) -> !llvm.ptr {
    %0 = llvm.call @omQueryEntryPoints_conv.mlir(%arg0) : (!llvm.ptr) -> !llvm.ptr
    llvm.return %0 : !llvm.ptr
  }
  llvm.func @omInputSignature_conv.mlir(%arg0: !llvm.ptr) -> !llvm.ptr {
    %0 = llvm.mlir.constant(0 : i32) : i32
    %1 = llvm.mlir.addressof @_entry_point_0_conv.mlir : !llvm.ptr
    %2 = llvm.bitcast %1 : !llvm.ptr to !llvm.ptr
    %3 = llvm.mlir.constant(15 : i64) : i64
    %4 = llvm.call @strncmp(%arg0, %2, %3) : (!llvm.ptr, !llvm.ptr, i64) -> i32
    %5 = llvm.icmp "eq" %4, %0 : i32
    llvm.cond_br %5, ^bb1, ^bb2
  ^bb1:  // pred: ^bb0
    %6 = llvm.mlir.addressof @_entry_point_0_in_sig_conv.mlir : !llvm.ptr
    %7 = llvm.bitcast %6 : !llvm.ptr to !llvm.ptr
    llvm.return %7 : !llvm.ptr
  ^bb2:  // pred: ^bb0
    %8 = llvm.mlir.addressof @_entry_point_1_conv.mlir : !llvm.ptr
    %9 = llvm.bitcast %8 : !llvm.ptr to !llvm.ptr
    %10 = llvm.mlir.constant(25 : i64) : i64
    %11 = llvm.call @strncmp(%arg0, %9, %10) : (!llvm.ptr, !llvm.ptr, i64) -> i32
    %12 = llvm.icmp "eq" %11, %0 : i32
    llvm.cond_br %12, ^bb3, ^bb4
  ^bb3:  // pred: ^bb2
    %13 = llvm.mlir.addressof @_entry_point_1_in_sig_conv.mlir : !llvm.ptr
    %14 = llvm.bitcast %13 : !llvm.ptr to !llvm.ptr
    llvm.return %14 : !llvm.ptr
  ^bb4:  // pred: ^bb2
    %15 = llvm.mlir.zero : !llvm.ptr
    llvm.return %15 : !llvm.ptr
  }
  llvm.func @omInputSignature(%arg0: !llvm.ptr) -> !llvm.ptr {
    %0 = llvm.call @omInputSignature_conv.mlir(%arg0) : (!llvm.ptr) -> !llvm.ptr
    llvm.return %0 : !llvm.ptr
  }
  llvm.func @omOutputSignature_conv.mlir(%arg0: !llvm.ptr) -> !llvm.ptr {
    %0 = llvm.mlir.constant(0 : i32) : i32
    %1 = llvm.mlir.addressof @_entry_point_0_conv.mlir : !llvm.ptr
    %2 = llvm.bitcast %1 : !llvm.ptr to !llvm.ptr
    %3 = llvm.mlir.constant(15 : i64) : i64
    %4 = llvm.call @strncmp(%arg0, %2, %3) : (!llvm.ptr, !llvm.ptr, i64) -> i32
    %5 = llvm.icmp "eq" %4, %0 : i32
    llvm.cond_br %5, ^bb1, ^bb2
  ^bb1:  // pred: ^bb0
    %6 = llvm.mlir.addressof @_entry_point_0_out_sig_conv.mlir : !llvm.ptr
    %7 = llvm.bitcast %6 : !llvm.ptr to !llvm.ptr
    llvm.return %7 : !llvm.ptr
  ^bb2:  // pred: ^bb0
    %8 = llvm.mlir.addressof @_entry_point_1_conv.mlir : !llvm.ptr
    %9 = llvm.bitcast %8 : !llvm.ptr to !llvm.ptr
    %10 = llvm.mlir.constant(25 : i64) : i64
    %11 = llvm.call @strncmp(%arg0, %9, %10) : (!llvm.ptr, !llvm.ptr, i64) -> i32
    %12 = llvm.icmp "eq" %11, %0 : i32
    llvm.cond_br %12, ^bb3, ^bb4
  ^bb3:  // pred: ^bb2
    %13 = llvm.mlir.addressof @_entry_point_1_out_sig_conv.mlir : !llvm.ptr
    %14 = llvm.bitcast %13 : !llvm.ptr to !llvm.ptr
    llvm.return %14 : !llvm.ptr
  ^bb4:  // pred: ^bb2
    %15 = llvm.mlir.zero : !llvm.ptr
    llvm.return %15 : !llvm.ptr
  }
  llvm.func @omOutputSignature(%arg0: !llvm.ptr) -> !llvm.ptr {
    %0 = llvm.call @omOutputSignature_conv.mlir(%arg0) : (!llvm.ptr) -> !llvm.ptr
    llvm.return %0 : !llvm.ptr
  }
  llvm.func @omCompilationInfo_conv.mlir() -> !llvm.ptr {
    %0 = llvm.mlir.addressof @om_compilation_info_json_conv.mlir : !llvm.ptr
    %1 = llvm.bitcast %0 : !llvm.ptr to !llvm.ptr
    llvm.return %1 : !llvm.ptr
  }
  llvm.func @omCompilationInfo() -> !llvm.ptr {
    %0 = llvm.call @omCompilationInfo_conv.mlir() : () -> !llvm.ptr
    llvm.return %0 : !llvm.ptr
  }
}

