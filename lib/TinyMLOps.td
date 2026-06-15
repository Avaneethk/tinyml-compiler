include "mlir/IR/OpBase.td"

//Imports MLIR TableGen primitives and op base definitions used to declare dialects and ops. This file provides the Dialect and Op templates and common traits/macros used below.
//Declares an op named matmul that belongs to the TinyML_Dialect. The Op<...> template parameters

def TinyML_Dialect : Dialect {
  let name = "tinyml";
  let cppNamespace = "::mlir::tinyml";
}

def TinyML_MatMulOp : Op<TinyML_Dialect, "matmul", []> {
  let summary = "TinyML matrix multiplication";
  let arguments = (ins AnyRankedTensor:$lhs,AnyRankedTensor:$rhs);
  let results = (outs AnyRankedTensor:$result);

  // Correct assembly format: must include `attr-dict`
 let assemblyFormat ="$lhs `,` $rhs attr-dict `:` type($lhs) `,` type($rhs) `->` type($result)";
}

def TinyML_ConstantOp : Op<TinyML_Dialect, "constant", []> {
  let summary = "TinyML constant tensor operation";
  let results = (outs AnyRankedTensor:$result);
  
  let hasCustomAssemblyFormat = 1;
}

def TinyML_AddOp : Op<TinyML_Dialect, "add", []> {
  let summary = "TinyML element-wise addition";
  let arguments = (ins 
    AnyRankedTensor:$lhs,  // Left operand
    AnyRankedTensor:$rhs   // Right operand
  );
  let results = (outs AnyRankedTensor:$result);
  
  let assemblyFormat = "$lhs `,` $rhs attr-dict `:` type($lhs) `,` type($rhs) `->` type($result)";
}