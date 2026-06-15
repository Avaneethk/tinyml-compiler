// lib/TinyMLOpsGen.cpp
// Force emission of TableGen-generated op declarations and definitions
// into the plugin .so so symbols like TypeIDResolver are defined.

#include "mlir/IR/OpImplementation.h"   // includes OpDefinition forward decls
#include "mlir/IR/OpDefinition.h"      // defines OpBuilder, ImplicitLocOpBuilder, OperationState
#include "mlir/IR/Builders.h"          // defines mlir::Builder and helpers
#include "mlir/IR/Attributes.h"        // attribute helpers (safe to include)
#include "mlir/IR/Types.h"             // shaped/tensor types used by generated code
#include "mlir/IR/BuiltinTypes.h"

// Emit full op class declarations (adaptor types, properties, etc.)
#define GET_OP_CLASSES
#include "TinyMLOps.h.inc"
#undef GET_OP_CLASSES

// Emit the op definitions (builders, parse/print, TypeID instantiations).
// The generated TinyMLOps.cpp.inc contains the definitions guarded by GET_OP_CLASSES.
#define GET_OP_CLASSES
#include "TinyMLOps.cpp.inc"
#undef GET_OP_CLASSES

// Custom parse/print for ConstantOp
namespace mlir::tinyml {

ParseResult ConstantOp::parse(OpAsmParser &parser, OperationState &result) {
  // Parse: constant(value) : tensor<...xf32>
  Attribute valueAttr;
  Type resultType;
  
  if (parser.parseLParen() || parser.parseAttribute(valueAttr) || 
      parser.parseRParen() || parser.parseColonType(resultType)) {
    return failure();
  }
  
  result.addAttribute("value", valueAttr);
  result.addTypes(resultType);
  return success();
}

void ConstantOp::print(OpAsmPrinter &printer) {
  printer << "constant(";
  auto dictAttrs = (*this)->getAttrDictionary();
  for (auto nameAttrPair : dictAttrs) {
    if (nameAttrPair.getName().str() == "value") {
      printer.printAttribute(nameAttrPair.getValue());
      break;
    }
  }
  printer << ") : " << getResult().getType();
}

}  // namespace mlir::tinyml
