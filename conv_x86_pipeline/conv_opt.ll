; ModuleID = 'conv.ll'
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
  %12 = call ptr @malloc(i64 340)
  %13 = ptrtoint ptr %12 to i64
  %14 = add i64 %13, 15
  %15 = and i64 %14, -16
  %16 = inttoptr i64 %15 to ptr
  br label %17

17:                                               ; preds = %114, %11
  %18 = phi i64 [ %115, %114 ], [ 0, %11 ]
  %19 = icmp slt i64 %18, 1
  br i1 %19, label %20, label %116

20:                                               ; preds = %17
  br label %21

21:                                               ; preds = %112, %20
  %22 = phi i64 [ %113, %112 ], [ 0, %20 ]
  %23 = icmp slt i64 %22, 3
  br i1 %23, label %24, label %114

24:                                               ; preds = %21
  br label %25

25:                                               ; preds = %110, %24
  %26 = phi i64 [ %111, %110 ], [ 0, %24 ]
  %27 = icmp slt i64 %26, 3
  br i1 %27, label %28, label %112

28:                                               ; preds = %25
  br label %29

29:                                               ; preds = %108, %28
  %30 = phi i64 [ %109, %108 ], [ 0, %28 ]
  %31 = icmp slt i64 %30, 1
  br i1 %31, label %32, label %110

32:                                               ; preds = %29
  br label %33

33:                                               ; preds = %106, %32
  %34 = phi i64 [ %107, %106 ], [ 0, %32 ]
  %35 = icmp slt i64 %34, 3
  br i1 %35, label %36, label %108

36:                                               ; preds = %33
  br label %37

37:                                               ; preds = %36
  br label %38

38:                                               ; preds = %37
  %39 = add i64 %22, %34
  %40 = icmp ult i64 %39, 5
  %41 = icmp sgt i64 %26, -1
  %42 = and i1 %40, %41
  %43 = select i1 %42, i64 %26, i64 0
  %44 = add i64 %18, %30
  %45 = mul nuw nsw i64 %39, 5
  %46 = select i1 %42, i64 %45, i64 0
  %.idx18 = mul nuw i64 %44, 100
  %47 = getelementptr inbounds nuw i8, ptr %1, i64 %.idx18
  %48 = getelementptr inbounds nuw float, ptr %47, i64 %46
  %49 = getelementptr inbounds nuw float, ptr %48, i64 %43
  %50 = load float, ptr %49, align 4
  %51 = select i1 %42, float %50, float 0.000000e+00
  %52 = mul nsw i64 %30, 9
  %53 = mul nsw i64 %34, 3
  %54 = add i64 %52, %53
  %.idx19 = mul nuw nsw i64 %18, 324
  %55 = getelementptr inbounds nuw i8, ptr %16, i64 %.idx19
  %.idx20 = mul nuw nsw i64 %54, 36
  %56 = getelementptr inbounds nuw i8, ptr %55, i64 %.idx20
  %.idx21 = mul i64 %22, 12
  %57 = getelementptr i8, ptr %56, i64 %.idx21
  %58 = getelementptr float, ptr %57, i64 %26
  store float %51, ptr %58, align 4
  br label %59

59:                                               ; preds = %38
  %60 = add i64 %22, %34
  %61 = add i64 %26, 1
  %62 = icmp ult i64 %60, 5
  %63 = icmp ult i64 %61, 5
  %64 = and i1 %62, %63
  %65 = select i1 %64, i64 %61, i64 0
  %66 = add i64 %18, %30
  %67 = mul nuw nsw i64 %60, 5
  %68 = select i1 %64, i64 %67, i64 0
  %.idx22 = mul nuw i64 %66, 100
  %69 = getelementptr inbounds nuw i8, ptr %1, i64 %.idx22
  %70 = getelementptr inbounds nuw float, ptr %69, i64 %68
  %71 = getelementptr inbounds nuw float, ptr %70, i64 %65
  %72 = load float, ptr %71, align 4
  %73 = select i1 %64, float %72, float 0.000000e+00
  %74 = mul nsw i64 %30, 9
  %75 = mul nsw i64 %34, 3
  %76 = add i64 %74, %75
  %.idx23 = mul nuw nsw i64 %18, 324
  %77 = getelementptr inbounds nuw i8, ptr %16, i64 %.idx23
  %.idx24 = mul i64 %76, 36
  %78 = getelementptr i8, ptr %77, i64 %.idx24
  %79 = getelementptr i8, ptr %78, i64 36
  %.idx25 = mul i64 %22, 12
  %80 = getelementptr i8, ptr %79, i64 %.idx25
  %81 = getelementptr float, ptr %80, i64 %26
  store float %73, ptr %81, align 4
  br label %82

82:                                               ; preds = %59
  %83 = add i64 %22, %34
  %84 = add i64 %26, 2
  %85 = icmp ult i64 %83, 5
  %86 = icmp ult i64 %84, 5
  %87 = and i1 %85, %86
  %88 = select i1 %87, i64 %84, i64 0
  %89 = add i64 %18, %30
  %90 = mul nuw nsw i64 %83, 5
  %91 = select i1 %87, i64 %90, i64 0
  %.idx26 = mul nuw i64 %89, 100
  %92 = getelementptr inbounds nuw i8, ptr %1, i64 %.idx26
  %93 = getelementptr inbounds nuw float, ptr %92, i64 %91
  %94 = getelementptr inbounds nuw float, ptr %93, i64 %88
  %95 = load float, ptr %94, align 4
  %96 = select i1 %87, float %95, float 0.000000e+00
  %97 = mul nsw i64 %30, 9
  %98 = mul nsw i64 %34, 3
  %99 = add i64 %97, %98
  %.idx27 = mul nuw nsw i64 %18, 324
  %100 = getelementptr inbounds nuw i8, ptr %16, i64 %.idx27
  %.idx28 = mul i64 %99, 36
  %101 = getelementptr i8, ptr %100, i64 %.idx28
  %102 = getelementptr i8, ptr %101, i64 72
  %.idx29 = mul i64 %22, 12
  %103 = getelementptr i8, ptr %102, i64 %.idx29
  %104 = getelementptr float, ptr %103, i64 %26
  store float %96, ptr %104, align 4
  br i1 false, label %105, label %106

105:                                              ; preds = %82
  unreachable

106:                                              ; preds = %82
  %107 = add i64 %34, 1
  br label %33

108:                                              ; preds = %33
  %109 = add i64 %30, 1
  br label %29

110:                                              ; preds = %29
  %111 = add i64 %26, 1
  br label %25

112:                                              ; preds = %25
  %113 = add i64 %22, 1
  br label %21

114:                                              ; preds = %21
  %115 = add i64 %18, 1
  br label %17

116:                                              ; preds = %17
  %117 = call ptr @malloc(i64 164)
  %118 = ptrtoint ptr %117 to i64
  %119 = add i64 %118, 127
  %120 = and i64 %119, -128
  %121 = inttoptr i64 %120 to ptr
  br label %122

122:                                              ; preds = %227, %116
  %123 = phi i64 [ %228, %227 ], [ 0, %116 ]
  %124 = icmp slt i64 %123, 1
  br i1 %124, label %125, label %229

125:                                              ; preds = %122
  br label %126

126:                                              ; preds = %221, %125
  %127 = phi i64 [ %226, %221 ], [ 0, %125 ]
  %128 = icmp slt i64 %127, 9
  br i1 %128, label %129, label %227

129:                                              ; preds = %126
  %130 = alloca float, align 4
  store float 0.000000e+00, ptr %130, align 4
  br label %131

131:                                              ; preds = %129
  br label %132

132:                                              ; preds = %131
  %.idx = mul nuw nsw i64 %123, 36
  %133 = getelementptr inbounds nuw i8, ptr @constant_3_conv.mlir, i64 %.idx
  %134 = load float, ptr %133, align 4
  %135 = getelementptr inbounds nuw float, ptr %16, i64 %127
  %136 = load float, ptr %135, align 4
  %137 = fmul float %134, %136
  %138 = load float, ptr %130, align 4
  %139 = fadd float %137, %138
  store float %139, ptr %130, align 4
  br label %140

140:                                              ; preds = %132
  %.idx9 = mul nuw nsw i64 %123, 36
  %141 = getelementptr inbounds nuw i8, ptr @constant_3_conv.mlir, i64 %.idx9
  %142 = getelementptr inbounds nuw i8, ptr %141, i64 4
  %143 = load float, ptr %142, align 4
  %144 = getelementptr inbounds nuw float, ptr %16, i64 %127
  %145 = getelementptr inbounds nuw i8, ptr %144, i64 36
  %146 = load float, ptr %145, align 4
  %147 = fmul float %143, %146
  %148 = load float, ptr %130, align 4
  %149 = fadd float %147, %148
  store float %149, ptr %130, align 4
  br label %150

150:                                              ; preds = %140
  %.idx10 = mul nuw nsw i64 %123, 36
  %151 = getelementptr inbounds nuw i8, ptr @constant_3_conv.mlir, i64 %.idx10
  %152 = getelementptr inbounds nuw i8, ptr %151, i64 8
  %153 = load float, ptr %152, align 4
  %154 = getelementptr inbounds nuw float, ptr %16, i64 %127
  %155 = getelementptr inbounds nuw i8, ptr %154, i64 72
  %156 = load float, ptr %155, align 4
  %157 = fmul float %153, %156
  %158 = load float, ptr %130, align 4
  %159 = fadd float %157, %158
  store float %159, ptr %130, align 4
  br label %160

160:                                              ; preds = %150
  %.idx11 = mul nuw nsw i64 %123, 36
  %161 = getelementptr inbounds nuw i8, ptr @constant_3_conv.mlir, i64 %.idx11
  %162 = getelementptr inbounds nuw i8, ptr %161, i64 12
  %163 = load float, ptr %162, align 4
  %164 = getelementptr inbounds nuw float, ptr %16, i64 %127
  %165 = getelementptr inbounds nuw i8, ptr %164, i64 108
  %166 = load float, ptr %165, align 4
  %167 = fmul float %163, %166
  %168 = load float, ptr %130, align 4
  %169 = fadd float %167, %168
  store float %169, ptr %130, align 4
  br label %170

170:                                              ; preds = %160
  %.idx12 = mul nuw nsw i64 %123, 36
  %171 = getelementptr inbounds nuw i8, ptr @constant_3_conv.mlir, i64 %.idx12
  %172 = getelementptr inbounds nuw i8, ptr %171, i64 16
  %173 = load float, ptr %172, align 4
  %174 = getelementptr inbounds nuw float, ptr %16, i64 %127
  %175 = getelementptr inbounds nuw i8, ptr %174, i64 144
  %176 = load float, ptr %175, align 4
  %177 = fmul float %173, %176
  %178 = load float, ptr %130, align 4
  %179 = fadd float %177, %178
  store float %179, ptr %130, align 4
  br label %180

180:                                              ; preds = %170
  %.idx13 = mul nuw nsw i64 %123, 36
  %181 = getelementptr inbounds nuw i8, ptr @constant_3_conv.mlir, i64 %.idx13
  %182 = getelementptr inbounds nuw i8, ptr %181, i64 20
  %183 = load float, ptr %182, align 4
  %184 = getelementptr inbounds nuw float, ptr %16, i64 %127
  %185 = getelementptr inbounds nuw i8, ptr %184, i64 180
  %186 = load float, ptr %185, align 4
  %187 = fmul float %183, %186
  %188 = load float, ptr %130, align 4
  %189 = fadd float %187, %188
  store float %189, ptr %130, align 4
  br label %190

190:                                              ; preds = %180
  %.idx14 = mul nuw nsw i64 %123, 36
  %191 = getelementptr inbounds nuw i8, ptr @constant_3_conv.mlir, i64 %.idx14
  %192 = getelementptr inbounds nuw i8, ptr %191, i64 24
  %193 = load float, ptr %192, align 4
  %194 = getelementptr inbounds nuw float, ptr %16, i64 %127
  %195 = getelementptr inbounds nuw i8, ptr %194, i64 216
  %196 = load float, ptr %195, align 4
  %197 = fmul float %193, %196
  %198 = load float, ptr %130, align 4
  %199 = fadd float %197, %198
  store float %199, ptr %130, align 4
  br label %200

200:                                              ; preds = %190
  %.idx15 = mul nuw nsw i64 %123, 36
  %201 = getelementptr inbounds nuw i8, ptr @constant_3_conv.mlir, i64 %.idx15
  %202 = getelementptr inbounds nuw i8, ptr %201, i64 28
  %203 = load float, ptr %202, align 4
  %204 = getelementptr inbounds nuw float, ptr %16, i64 %127
  %205 = getelementptr inbounds nuw i8, ptr %204, i64 252
  %206 = load float, ptr %205, align 4
  %207 = fmul float %203, %206
  %208 = load float, ptr %130, align 4
  %209 = fadd float %207, %208
  store float %209, ptr %130, align 4
  br label %210

210:                                              ; preds = %200
  %.idx16 = mul nuw nsw i64 %123, 36
  %211 = getelementptr inbounds nuw i8, ptr @constant_3_conv.mlir, i64 %.idx16
  %212 = getelementptr inbounds nuw i8, ptr %211, i64 32
  %213 = load float, ptr %212, align 4
  %214 = getelementptr inbounds nuw float, ptr %16, i64 %127
  %215 = getelementptr inbounds nuw i8, ptr %214, i64 288
  %216 = load float, ptr %215, align 4
  %217 = fmul float %213, %216
  %218 = load float, ptr %130, align 4
  %219 = fadd float %217, %218
  store float %219, ptr %130, align 4
  br i1 false, label %220, label %221

220:                                              ; preds = %210
  unreachable

221:                                              ; preds = %210
  %222 = load float, ptr %130, align 4
  %223 = fadd float %222, 0x3FACADC6C0000000
  %.idx17 = mul nuw nsw i64 %123, 36
  %224 = getelementptr inbounds nuw i8, ptr %121, i64 %.idx17
  %225 = getelementptr inbounds nuw float, ptr %224, i64 %127
  store float %223, ptr %225, align 4
  %226 = add i64 %127, 1
  br label %126

227:                                              ; preds = %126
  %228 = add i64 %123, 1
  br label %122

229:                                              ; preds = %122
  %230 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } poison, ptr %117, 0
  %231 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %230, ptr %121, 1
  %232 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %231, i64 0, 2
  %233 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %232, i64 1, 3, 0
  %234 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %233, i64 9, 4, 0
  %235 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %234, i64 1, 3, 1
  %236 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %235, i64 9, 4, 1
  %237 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %236, i64 3, 3, 2
  %238 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %237, i64 3, 4, 2
  %239 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %238, i64 3, 3, 3
  %240 = insertvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %239, i64 1, 4, 3
  ret { ptr, ptr, i64, [4 x i64], [4 x i64] } %240
}

define void @_mlir_ciface_main_graph_conv.mlir(ptr %0, ptr %1) {
  %.unpack = load ptr, ptr %1, align 8
  %.elt1 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %.unpack2 = load ptr, ptr %.elt1, align 8
  %.elt3 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %.unpack4 = load i64, ptr %.elt3, align 8
  %.elt5 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %.unpack6.unpack = load i64, ptr %.elt5, align 8
  %.unpack6.elt9 = getelementptr inbounds nuw i8, ptr %1, i64 32
  %.unpack6.unpack10 = load i64, ptr %.unpack6.elt9, align 8
  %.unpack6.elt11 = getelementptr inbounds nuw i8, ptr %1, i64 40
  %.unpack6.unpack12 = load i64, ptr %.unpack6.elt11, align 8
  %.unpack6.elt13 = getelementptr inbounds nuw i8, ptr %1, i64 48
  %.unpack6.unpack14 = load i64, ptr %.unpack6.elt13, align 8
  %.elt7 = getelementptr inbounds nuw i8, ptr %1, i64 56
  %.unpack8.unpack = load i64, ptr %.elt7, align 8
  %.unpack8.elt16 = getelementptr inbounds nuw i8, ptr %1, i64 64
  %.unpack8.unpack17 = load i64, ptr %.unpack8.elt16, align 8
  %.unpack8.elt18 = getelementptr inbounds nuw i8, ptr %1, i64 72
  %.unpack8.unpack19 = load i64, ptr %.unpack8.elt18, align 8
  %.unpack8.elt20 = getelementptr inbounds nuw i8, ptr %1, i64 80
  %.unpack8.unpack21 = load i64, ptr %.unpack8.elt20, align 8
  %3 = call { ptr, ptr, i64, [4 x i64], [4 x i64] } @main_graph_conv.mlir(ptr %.unpack, ptr %.unpack2, i64 %.unpack4, i64 %.unpack6.unpack, i64 %.unpack6.unpack10, i64 %.unpack6.unpack12, i64 %.unpack6.unpack14, i64 %.unpack8.unpack, i64 %.unpack8.unpack17, i64 %.unpack8.unpack19, i64 %.unpack8.unpack21)
  %.elt = extractvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %3, 0
  store ptr %.elt, ptr %0, align 8
  %.repack23 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %.elt24 = extractvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %3, 1
  store ptr %.elt24, ptr %.repack23, align 8
  %.repack25 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %.elt26 = extractvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %3, 2
  store i64 %.elt26, ptr %.repack25, align 8
  %.repack27 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %.elt28 = extractvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %3, 3
  %.elt28.elt = extractvalue [4 x i64] %.elt28, 0
  store i64 %.elt28.elt, ptr %.repack27, align 8
  %.repack27.repack31 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %.elt28.elt32 = extractvalue [4 x i64] %.elt28, 1
  store i64 %.elt28.elt32, ptr %.repack27.repack31, align 8
  %.repack27.repack33 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %.elt28.elt34 = extractvalue [4 x i64] %.elt28, 2
  store i64 %.elt28.elt34, ptr %.repack27.repack33, align 8
  %.repack27.repack35 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %.elt28.elt36 = extractvalue [4 x i64] %.elt28, 3
  store i64 %.elt28.elt36, ptr %.repack27.repack35, align 8
  %.repack29 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %.elt30 = extractvalue { ptr, ptr, i64, [4 x i64], [4 x i64] } %3, 4
  %.elt30.elt = extractvalue [4 x i64] %.elt30, 0
  store i64 %.elt30.elt, ptr %.repack29, align 8
  %.repack29.repack37 = getelementptr inbounds nuw i8, ptr %0, i64 64
  %.elt30.elt38 = extractvalue [4 x i64] %.elt30, 1
  store i64 %.elt30.elt38, ptr %.repack29.repack37, align 8
  %.repack29.repack39 = getelementptr inbounds nuw i8, ptr %0, i64 72
  %.elt30.elt40 = extractvalue [4 x i64] %.elt30, 2
  store i64 %.elt30.elt40, ptr %.repack29.repack39, align 8
  %.repack29.repack41 = getelementptr inbounds nuw i8, ptr %0, i64 80
  %.elt30.elt42 = extractvalue [4 x i64] %.elt30, 3
  store i64 %.elt30.elt42, ptr %.repack29.repack41, align 8
  ret void
}

define ptr @run_main_graph_conv.mlir(ptr %0) {
  %2 = call ptr @omTensorListGetOmtArray(ptr %0)
  %3 = alloca { ptr, ptr, i64, [4 x i64], [4 x i64] }, align 8
  %4 = load ptr, ptr %2, align 8
  %5 = alloca { ptr, ptr, i64, [4 x i64], [4 x i64] }, align 8
  %6 = call ptr @omTensorGetDataPtr(ptr %4)
  %7 = call ptr @omTensorGetShape(ptr %4)
  %8 = call ptr @omTensorGetStrides(ptr %4)
  %9 = load i64, ptr %7, align 8
  %10 = load i64, ptr %8, align 8
  %11 = getelementptr i8, ptr %7, i64 8
  %12 = load i64, ptr %11, align 8
  %13 = getelementptr i8, ptr %8, i64 8
  %14 = load i64, ptr %13, align 8
  %15 = getelementptr i8, ptr %7, i64 16
  %16 = load i64, ptr %15, align 8
  %17 = getelementptr i8, ptr %8, i64 16
  %18 = load i64, ptr %17, align 8
  %19 = getelementptr i8, ptr %7, i64 24
  %20 = load i64, ptr %19, align 8
  %21 = getelementptr i8, ptr %8, i64 24
  %22 = load i64, ptr %21, align 8
  store ptr %6, ptr %5, align 8
  %.repack1 = getelementptr inbounds nuw i8, ptr %5, i64 8
  store ptr %6, ptr %.repack1, align 8
  %.repack3 = getelementptr inbounds nuw i8, ptr %5, i64 16
  store i64 0, ptr %.repack3, align 8
  %.repack5 = getelementptr inbounds nuw i8, ptr %5, i64 24
  store i64 %9, ptr %.repack5, align 8
  %.repack5.repack9 = getelementptr inbounds nuw i8, ptr %5, i64 32
  store i64 %12, ptr %.repack5.repack9, align 8
  %.repack5.repack11 = getelementptr inbounds nuw i8, ptr %5, i64 40
  store i64 %16, ptr %.repack5.repack11, align 8
  %.repack5.repack13 = getelementptr inbounds nuw i8, ptr %5, i64 48
  store i64 %20, ptr %.repack5.repack13, align 8
  %.repack7 = getelementptr inbounds nuw i8, ptr %5, i64 56
  store i64 %10, ptr %.repack7, align 8
  %.repack7.repack15 = getelementptr inbounds nuw i8, ptr %5, i64 64
  store i64 %14, ptr %.repack7.repack15, align 8
  %.repack7.repack17 = getelementptr inbounds nuw i8, ptr %5, i64 72
  store i64 %18, ptr %.repack7.repack17, align 8
  %.repack7.repack19 = getelementptr inbounds nuw i8, ptr %5, i64 80
  store i64 %22, ptr %.repack7.repack19, align 8
  call void @_mlir_ciface_main_graph_conv.mlir(ptr nonnull %3, ptr nonnull %5)
  %.unpack = load ptr, ptr %3, align 8
  %.elt21 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %.unpack22 = load ptr, ptr %.elt21, align 8
  %.elt25 = getelementptr inbounds nuw i8, ptr %3, i64 24
  %.unpack26.unpack = load i64, ptr %.elt25, align 8
  %.unpack26.elt29 = getelementptr inbounds nuw i8, ptr %3, i64 32
  %.unpack26.unpack30 = load i64, ptr %.unpack26.elt29, align 8
  %.unpack26.elt31 = getelementptr inbounds nuw i8, ptr %3, i64 40
  %.unpack26.unpack32 = load i64, ptr %.unpack26.elt31, align 8
  %.unpack26.elt33 = getelementptr inbounds nuw i8, ptr %3, i64 48
  %.unpack26.unpack34 = load i64, ptr %.unpack26.elt33, align 8
  %.elt27 = getelementptr inbounds nuw i8, ptr %3, i64 56
  %.unpack28.unpack = load i64, ptr %.elt27, align 8
  %.unpack28.elt36 = getelementptr inbounds nuw i8, ptr %3, i64 64
  %.unpack28.unpack37 = load i64, ptr %.unpack28.elt36, align 8
  %.unpack28.elt38 = getelementptr inbounds nuw i8, ptr %3, i64 72
  %.unpack28.unpack39 = load i64, ptr %.unpack28.elt38, align 8
  %.unpack28.elt40 = getelementptr inbounds nuw i8, ptr %3, i64 80
  %.unpack28.unpack41 = load i64, ptr %.unpack28.elt40, align 8
  %23 = alloca ptr, align 8
  %24 = call ptr @omTensorCreateUntyped(i64 4)
  call void @omTensorSetDataPtr(ptr %24, i64 1, ptr %.unpack, ptr %.unpack22)
  call void @omTensorSetDataType(ptr %24, i64 1)
  %25 = call ptr @omTensorGetShape(ptr %24)
  %26 = call ptr @omTensorGetStrides(ptr %24)
  store i64 %.unpack26.unpack, ptr %25, align 8
  store i64 %.unpack28.unpack, ptr %26, align 8
  %27 = getelementptr i8, ptr %25, i64 8
  store i64 %.unpack26.unpack30, ptr %27, align 8
  %28 = getelementptr i8, ptr %26, i64 8
  store i64 %.unpack28.unpack37, ptr %28, align 8
  %29 = getelementptr i8, ptr %25, i64 16
  store i64 %.unpack26.unpack32, ptr %29, align 8
  %30 = getelementptr i8, ptr %26, i64 16
  store i64 %.unpack28.unpack39, ptr %30, align 8
  %31 = getelementptr i8, ptr %25, i64 24
  store i64 %.unpack26.unpack34, ptr %31, align 8
  %32 = getelementptr i8, ptr %26, i64 24
  store i64 %.unpack28.unpack41, ptr %32, align 8
  store ptr %24, ptr %23, align 8
  %33 = call ptr @omTensorListCreate(ptr nonnull %23, i64 1)
  ret ptr %33
}

define ptr @run_main_graph(ptr %0) {
  %2 = call ptr @run_main_graph_conv.mlir(ptr %0)
  ret ptr %2
}

define ptr @omQueryEntryPoints_conv.mlir(ptr %0) {
  %.not = icmp eq ptr %0, null
  br i1 %.not, label %3, label %2

2:                                                ; preds = %1
  store i64 2, ptr %0, align 8
  br label %3

3:                                                ; preds = %2, %1
  ret ptr @_entry_point_arrays_conv.mlir
}

define ptr @omQueryEntryPoints(ptr %0) {
  %2 = call ptr @omQueryEntryPoints_conv.mlir(ptr %0)
  ret ptr %2
}

define ptr @omInputSignature_conv.mlir(ptr %0) {
  %2 = call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(15) @_entry_point_0_conv.mlir, i64 15)
  %3 = icmp eq i32 %2, 0
  br i1 %3, label %4, label %5

4:                                                ; preds = %1
  ret ptr @_entry_point_0_in_sig_conv.mlir

5:                                                ; preds = %1
  %6 = call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(25) @_entry_point_1_conv.mlir, i64 25)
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
  %2 = call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(15) @_entry_point_0_conv.mlir, i64 15)
  %3 = icmp eq i32 %2, 0
  br i1 %3, label %4, label %5

4:                                                ; preds = %1
  ret ptr @_entry_point_0_out_sig_conv.mlir

5:                                                ; preds = %1
  %6 = call i32 @strncmp(ptr noundef nonnull dereferenceable(1) %0, ptr noundef nonnull dereferenceable(25) @_entry_point_1_conv.mlir, i64 25)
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
