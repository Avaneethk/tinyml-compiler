; ModuleID = 'LLVMDialectModule'
source_filename = "LLVMDialectModule"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@om_compilation_info_json_conv.mlir = internal constant [288 x i8] c"{\0A\22compiler_version\22: \22onnx-mlir version 0.5.1 (0c44108f)\22,\0A\22compile_options\22: \22--EmitMLIR conv.onnx -o conv.mlir\22,\0A\22op_stats\22: {\0A  \22func.return.4D\22 : 1,\0A  \22onnx.Constant\22 : 4,\0A  \22onnx.Gemm.2D.2D.2D\22 : 1,\0A  \22onnx.Im2Col.4D\22 : 1,\0A  \22onnx.Reshape.2D.1D\22 : 1,\0A  \22onnx.Reshape.3D.1D\22 : 1\0A}\0A}\00"
@_entry_point_1_conv.mlir = constant [25 x i8] c"run_main_graph_conv.mlir\00"
@_entry_point_1_in_sig_conv.mlir = constant [73 x i8] c"[    { \22type\22 : \22f32\22 , \22dims\22 : [1 , 1 , 5 , 5] , \22name\22 : \22input\22 }\0A\0A]\00"
@_entry_point_1_out_sig_conv.mlir = constant [73 x i8] c"[   { \22type\22 : \22f32\22 , \22dims\22 : [1 , 1 , 3 , 3] , \22name\22 : \22output\22 }\0A\0A]\00"
@_entry_point_0_conv.mlir = constant [15 x i8] c"run_main_graph\00"
@_entry_point_0_in_sig_conv.mlir = constant [73 x i8] c"[    { \22type\22 : \22f32\22 , \22dims\22 : [1 , 1 , 5 , 5] , \22name\22 : \22input\22 }\0A\0A]\00"
@_entry_point_0_out_sig_conv.mlir = constant [73 x i8] c"[   { \22type\22 : \22f32\22 , \22dims\22 : [1 , 1 , 3 , 3] , \22name\22 : \22output\22 }\0A\0A]\00"
@constant_3_conv.mlir = internal constant [1 x [9 x float]] [[9 x float] [float 0x3FBD691400000000, float 0x3F8F603000000000, float 0x3FB5921A00000000, float 0x3FB6BAF200000000, float 0x3FBEC6CA00000000, float 0xBFD2D3FA00000000, float 0xBFBA662B60000000, float 0x3FC9417660000000, float 0x3FB9F766C0000000]], align 16
@constant_2_conv.mlir = internal constant [1 x [1 x float]] [[1 x float] [float 0x3FACADC6C0000000]], align 16
@_entry_point_arrays_conv.mlir = internal constant [3 x ptr] [ptr @_entry_point_0_conv.mlir, ptr @_entry_point_1_conv.mlir, ptr null]

declare i32 @strncmp(ptr, ptr, i64)

declare void @omGetExternalConstantAddr(ptr, ptr, i64)

declare i1 @omUnloadConstantData(ptr, i64)

declare i1 @omLoadConstantData(ptr, ptr, i64, i64)

declare i64 @omTensorListGetSize(ptr)

declare void @omTensorPrint(ptr, ptr)

declare ptr @omTensorListGetOmtArray(ptr)

declare void @omTensorSetDataType(ptr, i64)

declare i64 @omTensorGetDataType(ptr)

declare ptr @omTensorGetStrides(ptr)

declare ptr @omTensorGetShape(ptr)

declare i64 @omTensorGetRank(ptr)

declare void @omTensorSetDataPtr(ptr, i64, ptr, ptr)

declare ptr @omTensorGetDataPtr(ptr)

declare void @omTensorDestroy(ptr)

declare ptr @omTensorCreateUntyped(i64)

declare ptr @omTensorListCreate(ptr, i64)

declare ptr @malloc(i64)

define { ptr, ptr, i64, [4 x i64], [4 x i64] } @main_graph_conv.mlir(ptr %0, ptr %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6, i64 %7, i64 %8, i64 %9, i64 %10) {
  %12 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } poison, ptr %0, 0
  %13 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %12, ptr %1, 1
  %14 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %13, i64 %2, 2
  %15 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %14, i64 %3, 3, 0
  %16 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %15, i64 %7, 4, 0
  %17 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %16, i64 %4, 3, 1
  %18 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %17, i64 %8, 4, 1
  %19 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %18, i64 %5, 3, 2
  %20 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %19, i64 %9, 4, 2
  %21 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %20, i64 %6, 3, 3
  %22 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %21, i64 %10, 4, 3
  %23 = call ptr @malloc(i64 340)
  %24 = ptrtoint ptr %23 to i64
  %25 = add i64 %24, 15
  %26 = urem i64 %25, 16
  %27 = sub i64 %25, %26
  %28 = inttoptr i64 %27 to ptr
  %29 = insertvalue { ptr, ptr, i64, [3 x i64], [3 x i64] } poison, ptr %23, 0
  %30 = insertvalue { ptr, ptr, i64, [3 x i64], [3 x i64] } %29, ptr %28, 1
  %31 = insertvalue { ptr, ptr, i64, [3 x i64], [3 x i64] } %30, i64 0, 2
  %32 = insertvalue { ptr, ptr, i64, [3 x i64], [3 x i64] } %31, i64 1, 3, 0
  %33 = insertvalue { ptr, ptr, i64, [3 x i64], [3 x i64] } %32, i64 9, 3, 1
  %34 = insertvalue { ptr, ptr, i64, [3 x i64], [3 x i64] } %33, i64 9, 3, 2
  %35 = insertvalue { ptr, ptr, i64, [3 x i64], [3 x i64] } %34, i64 81, 4, 0
  %36 = insertvalue { ptr, ptr, i64, [3 x i64], [3 x i64] } %35, i64 9, 4, 1
  %37 = insertvalue { ptr, ptr, i64, [3 x i64], [3 x i64] } %36, i64 1, 4, 2
  br label %38

38:                                               ; preds = %104, %11
  %39 = phi i64 [ %105, %104 ], [ 0, %11 ]
  %40 = icmp slt i64 %39, 1
  br i1 %40, label %41, label %106

41:                                               ; preds = %38
  br label %42

42:                                               ; preds = %102, %41
  %43 = phi i64 [ %103, %102 ], [ 0, %41 ]
  %44 = icmp slt i64 %43, 3
  br i1 %44, label %45, label %104

45:                                               ; preds = %42
  br label %46

46:                                               ; preds = %100, %45
  %47 = phi i64 [ %101, %100 ], [ 0, %45 ]
  %48 = icmp slt i64 %47, 3
  br i1 %48, label %49, label %102

49:                                               ; preds = %46
  br label %50

50:                                               ; preds = %98, %49
  %51 = phi i64 [ %99, %98 ], [ 0, %49 ]
  %52 = icmp slt i64 %51, 1
  br i1 %52, label %53, label %100

53:                                               ; preds = %50
  br label %54

54:                                               ; preds = %96, %53
  %55 = phi i64 [ %97, %96 ], [ 0, %53 ]
  %56 = icmp slt i64 %55, 3
  br i1 %56, label %57, label %98

57:                                               ; preds = %54
  br label %58

58:                                               ; preds = %61, %57
  %59 = phi i64 [ %95, %61 ], [ 0, %57 ]
  %60 = icmp slt i64 %59, 3
  br i1 %60, label %61, label %96

61:                                               ; preds = %58
  %62 = add i64 %43, %55
  %63 = add i64 %47, %59
  %64 = icmp sge i64 %62, 0
  %65 = icmp slt i64 %62, 5
  %66 = and i1 %64, %65
  %67 = icmp sge i64 %63, 0
  %68 = icmp slt i64 %63, 5
  %69 = and i1 %67, %68
  %70 = and i1 %66, %69
  %71 = select i1 %70, i64 %62, i64 0
  %72 = select i1 %70, i64 %63, i64 0
  %73 = extractvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %22, 1
  %74 = mul nuw nsw i64 %39, 25
  %75 = mul nuw nsw i64 %51, 25
  %76 = add nuw nsw i64 %74, %75
  %77 = mul nuw nsw i64 %71, 5
  %78 = add nuw nsw i64 %76, %77
  %79 = add nuw nsw i64 %78, %72
  %80 = getelementptr inbounds nuw float, ptr %73, i64 %79
  %81 = load float, ptr %80, align 4
  %82 = select i1 %70, float %81, float 0.000000e+00
  %83 = mul nsw i64 %51, 9
  %84 = mul nsw i64 %55, 3
  %85 = add i64 %83, %84
  %86 = add i64 %85, %59
  %87 = mul nsw i64 %43, 3
  %88 = add i64 %87, %47
  %89 = extractvalue { ptr, ptr, i64, [3 x i64], [3 x i64] } %37, 1
  %90 = mul nuw nsw i64 %39, 81
  %91 = mul nuw nsw i64 %86, 9
  %92 = add nuw nsw i64 %90, %91
  %93 = add nuw nsw i64 %92, %88
  %94 = getelementptr inbounds nuw float, ptr %89, i64 %93
  store float %82, ptr %94, align 4
  %95 = add i64 %59, 1
  br label %58

96:                                               ; preds = %58
  %97 = add i64 %55, 1
  br label %54

98:                                               ; preds = %54
  %99 = add i64 %51, 1
  br label %50

100:                                              ; preds = %50
  %101 = add i64 %47, 1
  br label %46

102:                                              ; preds = %46
  %103 = add i64 %43, 1
  br label %42

104:                                              ; preds = %42
  %105 = add i64 %39, 1
  br label %38

106:                                              ; preds = %38
  %107 = extractvalue { ptr, ptr, i64, [3 x i64], [3 x i64] } %37, 0
  %108 = extractvalue { ptr, ptr, i64, [3 x i64], [3 x i64] } %37, 1
  %109 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } poison, ptr %107, 0
  %110 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %109, ptr %108, 1
  %111 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %110, i64 0, 2
  %112 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %111, i64 9, 3, 0
  %113 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %112, i64 9, 4, 0
  %114 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %113, i64 9, 3, 1
  %115 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %114, i64 1, 4, 1
  %116 = call ptr @malloc(i64 164)
  %117 = ptrtoint ptr %116 to i64
  %118 = add i64 %117, 127
  %119 = urem i64 %118, 128
  %120 = sub i64 %118, %119
  %121 = inttoptr i64 %120 to ptr
  %122 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } poison, ptr %116, 0
  %123 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %122, ptr %121, 1
  %124 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %123, i64 0, 2
  %125 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %124, i64 1, 3, 0
  %126 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %125, i64 9, 3, 1
  %127 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %126, i64 9, 4, 0
  %128 = insertvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %127, i64 1, 4, 1
  br label %129

129:                                              ; preds = %171, %106
  %130 = phi i64 [ %172, %171 ], [ 0, %106 ]
  %131 = icmp slt i64 %130, 1
  br i1 %131, label %132, label %173

132:                                              ; preds = %129
  br label %133

133:                                              ; preds = %161, %132
  %134 = phi i64 [ %170, %161 ], [ 0, %132 ]
  %135 = icmp slt i64 %134, 9
  br i1 %135, label %136, label %171

136:                                              ; preds = %133
  %137 = alloca float, i64 1, align 4
  %138 = insertvalue { ptr, ptr, i64 } poison, ptr %137, 0
  %139 = insertvalue { ptr, ptr, i64 } %138, ptr %137, 1
  %140 = insertvalue { ptr, ptr, i64 } %139, i64 0, 2
  %141 = extractvalue { ptr, ptr, i64 } %140, 1
  store float 0.000000e+00, ptr %141, align 4
  br label %142

142:                                              ; preds = %145, %136
  %143 = phi i64 [ %160, %145 ], [ 0, %136 ]
  %144 = icmp slt i64 %143, 9
  br i1 %144, label %145, label %161

145:                                              ; preds = %142
  %146 = mul nuw nsw i64 %130, 9
  %147 = add nuw nsw i64 %146, %143
  %148 = getelementptr inbounds nuw float, ptr @constant_3_conv.mlir, i64 %147
  %149 = load float, ptr %148, align 4
  %150 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %115, 1
  %151 = mul nuw nsw i64 %143, 9
  %152 = add nuw nsw i64 %151, %134
  %153 = getelementptr inbounds nuw float, ptr %150, i64 %152
  %154 = load float, ptr %153, align 4
  %155 = fmul float %149, %154
  %156 = extractvalue { ptr, ptr, i64 } %140, 1
  %157 = load float, ptr %156, align 4
  %158 = fadd float %155, %157
  %159 = extractvalue { ptr, ptr, i64 } %140, 1
  store float %158, ptr %159, align 4
  %160 = add i64 %143, 1
  br label %142

161:                                              ; preds = %142
  %162 = extractvalue { ptr, ptr, i64 } %140, 1
  %163 = load float, ptr %162, align 4
  %164 = load float, ptr @constant_2_conv.mlir, align 4
  %165 = fadd float %163, %164
  %166 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %128, 1
  %167 = mul nuw nsw i64 %130, 9
  %168 = add nuw nsw i64 %167, %134
  %169 = getelementptr inbounds nuw float, ptr %166, i64 %168
  store float %165, ptr %169, align 4
  %170 = add i64 %134, 1
  br label %133

171:                                              ; preds = %133
  %172 = add i64 %130, 1
  br label %129

173:                                              ; preds = %129
  %174 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %128, 0
  %175 = extractvalue { ptr, ptr, i64, [2 x i64], [2 x i64] } %128, 1
  %176 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } poison, ptr %174, 0
  %177 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %176, ptr %175, 1
  %178 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %177, i64 0, 2
  %179 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %178, i64 1, 3, 0
  %180 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %179, i64 9, 4, 0
  %181 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %180, i64 1, 3, 1
  %182 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %181, i64 9, 4, 1
  %183 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %182, i64 3, 3, 2
  %184 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %183, i64 3, 4, 2
  %185 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %184, i64 3, 3, 3
  %186 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %185, i64 1, 4, 3
  ret { ptr, ptr, i64, [4 x i64], [4 x i64] } %186
}

define void @_mlir_ciface_main_graph_conv.mlir(ptr %0, ptr %1) {
  %3 = load { ptr, ptr, i64, [4 x i64], [4 x i64] }, ptr %1, align 8
  %4 = extractvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %3, 0
  %5 = extractvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %3, 1
  %6 = extractvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %3, 2
  %7 = extractvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %3, 3, 0
  %8 = extractvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %3, 3, 1
  %9 = extractvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %3, 3, 2
  %10 = extractvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %3, 3, 3
  %11 = extractvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %3, 4, 0
  %12 = extractvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %3, 4, 1
  %13 = extractvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %3, 4, 2
  %14 = extractvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %3, 4, 3
  %15 = call { ptr, ptr, i64, [4 x i64], [4 x i64] } @main_graph_conv.mlir(ptr %4, ptr %5, i64 %6, i64 %7, i64 %8, i64 %9, i64 %10, i64 %11, i64 %12, i64 %13, i64 %14)
  store { ptr, ptr, i64, [4 x i64], [4 x i64] } %15, ptr %0, align 8
  ret void
}

define ptr @run_main_graph_conv.mlir(ptr %0) {
  %2 = call ptr @omTensorListGetOmtArray(ptr %0)
  %3 = alloca { ptr, ptr, i64, [4 x i64], [4 x i64] }, i64 1, align 8
  %4 = getelementptr ptr, ptr %2, i32 0
  %5 = load ptr, ptr %4, align 8
  %6 = alloca { ptr, ptr, i64, [4 x i64], [4 x i64] }, i64 1, align 8
  %7 = call ptr @omTensorGetDataPtr(ptr %5)
  %8 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } undef, ptr %7, 0
  %9 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %8, ptr %7, 1
  %10 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %9, i64 0, 2
  %11 = call ptr @omTensorGetShape(ptr %5)
  %12 = call ptr @omTensorGetStrides(ptr %5)
  %13 = getelementptr i64, ptr %11, i32 0
  %14 = load i64, ptr %13, align 8
  %15 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %10, i64 %14, 3, 0
  %16 = getelementptr i64, ptr %12, i32 0
  %17 = load i64, ptr %16, align 8
  %18 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %15, i64 %17, 4, 0
  %19 = getelementptr i64, ptr %11, i32 1
  %20 = load i64, ptr %19, align 8
  %21 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %18, i64 %20, 3, 1
  %22 = getelementptr i64, ptr %12, i32 1
  %23 = load i64, ptr %22, align 8
  %24 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %21, i64 %23, 4, 1
  %25 = getelementptr i64, ptr %11, i32 2
  %26 = load i64, ptr %25, align 8
  %27 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %24, i64 %26, 3, 2
  %28 = getelementptr i64, ptr %12, i32 2
  %29 = load i64, ptr %28, align 8
  %30 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %27, i64 %29, 4, 2
  %31 = getelementptr i64, ptr %11, i32 3
  %32 = load i64, ptr %31, align 8
  %33 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %30, i64 %32, 3, 3
  %34 = getelementptr i64, ptr %12, i32 3
  %35 = load i64, ptr %34, align 8
  %36 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %33, i64 %35, 4, 3
  store { ptr, ptr, i64, [4 x i64], [4 x i64] } %36, ptr %6, align 8
  call void @_mlir_ciface_main_graph_conv.mlir(ptr %3, ptr %6)
  %37 = load { ptr, ptr, i64, [4 x i64], [4 x i64] }, ptr %3, align 8
  %38 = alloca ptr, i64 1, align 8
  %39 = call ptr @omTensorCreateUntyped(i64 4)
  %40 = extractvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %37, 0
  %41 = extractvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %37, 1
  call void @omTensorSetDataPtr(ptr %39, i64 1, ptr %40, ptr %41)
  call void @omTensorSetDataType(ptr %39, i64 1)
  %42 = call ptr @omTensorGetShape(ptr %39)
  %43 = call ptr @omTensorGetStrides(ptr %39)
  %44 = extractvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %37, 3, 0
  %45 = getelementptr i64, ptr %42, i32 0
  store i64 %44, ptr %45, align 8
  %46 = extractvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %37, 4, 0
  %47 = getelementptr i64, ptr %43, i32 0
  store i64 %46, ptr %47, align 8
  %48 = extractvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %37, 3, 1
  %49 = getelementptr i64, ptr %42, i32 1
  store i64 %48, ptr %49, align 8
  %50 = extractvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %37, 4, 1
  %51 = getelementptr i64, ptr %43, i32 1
  store i64 %50, ptr %51, align 8
  %52 = extractvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %37, 3, 2
  %53 = getelementptr i64, ptr %42, i32 2
  store i64 %52, ptr %53, align 8
  %54 = extractvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %37, 4, 2
  %55 = getelementptr i64, ptr %43, i32 2
  store i64 %54, ptr %55, align 8
  %56 = extractvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %37, 3, 3
  %57 = getelementptr i64, ptr %42, i32 3
  store i64 %56, ptr %57, align 8
  %58 = extractvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %37, 4, 3
  %59 = getelementptr i64, ptr %43, i32 3
  store i64 %58, ptr %59, align 8
  %60 = getelementptr ptr, ptr %38, i32 0
  store ptr %39, ptr %60, align 8
  %61 = call ptr @omTensorListCreate(ptr %38, i64 1)
  ret ptr %61
}

define ptr @run_main_graph(ptr %0) {
  %2 = call ptr @run_main_graph_conv.mlir(ptr %0)
  ret ptr %2
}

define ptr @omQueryEntryPoints_conv.mlir(ptr %0) {
  %2 = icmp ne ptr %0, null
  br i1 %2, label %3, label %5

3:                                                ; preds = %1
  %4 = getelementptr i64, ptr %0, i32 0
  store i64 2, ptr %4, align 8
  br label %5

5:                                                ; preds = %3, %1
  ret ptr @_entry_point_arrays_conv.mlir
}

define ptr @omQueryEntryPoints(ptr %0) {
  %2 = call ptr @omQueryEntryPoints_conv.mlir(ptr %0)
  ret ptr %2
}

define ptr @omInputSignature_conv.mlir(ptr %0) {
  %2 = call i32 @strncmp(ptr %0, ptr @_entry_point_0_conv.mlir, i64 15)
  %3 = icmp eq i32 %2, 0
  br i1 %3, label %4, label %5

4:                                                ; preds = %1
  ret ptr @_entry_point_0_in_sig_conv.mlir

5:                                                ; preds = %1
  %6 = call i32 @strncmp(ptr %0, ptr @_entry_point_1_conv.mlir, i64 25)
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %8, label %9

8:                                                ; preds = %5
  ret ptr @_entry_point_1_in_sig_conv.mlir

9:                                                ; preds = %5
  ret ptr null
}

define ptr @omInputSignature(ptr %0) {
  %2 = call ptr @omInputSignature_conv.mlir(ptr %0)
  ret ptr %2
}

define ptr @omOutputSignature_conv.mlir(ptr %0) {
  %2 = call i32 @strncmp(ptr %0, ptr @_entry_point_0_conv.mlir, i64 15)
  %3 = icmp eq i32 %2, 0
  br i1 %3, label %4, label %5

4:                                                ; preds = %1
  ret ptr @_entry_point_0_out_sig_conv.mlir

5:                                                ; preds = %1
  %6 = call i32 @strncmp(ptr %0, ptr @_entry_point_1_conv.mlir, i64 25)
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %8, label %9

8:                                                ; preds = %5
  ret ptr @_entry_point_1_out_sig_conv.mlir

9:                                                ; preds = %5
  ret ptr null
}

define ptr @omOutputSignature(ptr %0) {
  %2 = call ptr @omOutputSignature_conv.mlir(ptr %0)
  ret ptr %2
}

define ptr @omCompilationInfo_conv.mlir() {
  ret ptr @om_compilation_info_json_conv.mlir
}

define ptr @omCompilationInfo() {
  %1 = call ptr @omCompilationInfo_conv.mlir()
  ret ptr %1
}

!llvm.module.flags = !{!0}

!0 = !{i32 2, !"Debug Info Version", i32 3}
