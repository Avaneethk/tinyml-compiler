// lib/TinyMLToLinalg.cpp
// /lowers tinyml.matmul ops to linalg.matmul inside an MLIR ModuleOp
#include "TinyMLToLinalg.h"

#include "TinyMLDialect.h"

#include "mlir/Dialect/Arith/IR/Arith.h"
#include "mlir/Dialect/Linalg/IR/Linalg.h"
#include "mlir/Dialect/Tensor/IR/Tensor.h"
#include "mlir/IR/Builders.h"
#include "mlir/IR/OpImplementation.h"
#include "mlir/IR/PatternMatch.h"
#include "mlir/IR/BuiltinTypes.h"
#include "mlir/Pass/Pass.h"
#include "mlir/Support/TypeID.h"

// Ensure TableGen emits full op classes.
#define GET_OP_CLASSES
#include "TinyMLOps.h.inc"


using namespace mlir;
using namespace mlir::tinyml; 

//Pass wrapper is a helper class that provides boilerplate for defining a pass. It takes care of things like pass registration, command-line options, and pass management. You can focus on implementing the core logic of your pass by overriding the runOnOperation() method.
namespace {

struct TinyMLToLinalgPass
: public PassWrapper<TinyMLToLinalgPass,
OperationPass<ModuleOp>> {

MLIR_DEFINE_EXPLICIT_INTERNAL_INLINE_TYPE_ID(TinyMLToLinalgPass)

llvm::StringRef getArgument() const override {
return "tinyml-to-linalg";
}

llvm::StringRef getDescription() const override {
return "Lower TinyML dialect to Linalg";
}

void getDependentDialects(mlir::DialectRegistry &registry) const override {
  registry.insert<mlir::tensor::TensorDialect>();
  registry.insert<mlir::linalg::LinalgDialect>();
  registry.insert<mlir::arith::ArithDialect>();
   // add others you use
}
//ModuleOp module = getOperation(); gives you an in‑memory MLIR module object — the root Operation that contains the IR (ops, functions, attributes, locations) that was parsed from a .mlir file

void runOnOperation() override {
  ModuleOp module = getOperation();

  // Lower matmul operations
  module.walk([&](tinyml::MatMulOp matmul) {
    OpBuilder builder(matmul);

    Value lhs = matmul.getLhs();
    Value rhs = matmul.getRhs();

    auto resultType =
        llvm::cast<RankedTensorType>(matmul.getResult().getType());

    // Create an empty tensor for the output
    Value init = builder.create<tensor::EmptyOp>(
        matmul.getLoc(), resultType.getShape(),
        resultType.getElementType());

    // Create linalg.matmul
    auto linalgMatmul = builder.create<linalg::MatmulOp>(
        matmul.getLoc(), TypeRange{resultType}, ValueRange{lhs, rhs},
        ValueRange{init});

    // Replace TinyML op with the new Linalg op
    matmul.replaceAllUsesWith(linalgMatmul.getResult(0));
    matmul.erase();
  });

  // Lower tiny.constant operations
  module.walk([&](tinyml::ConstantOp constOp) {
    OpBuilder builder(constOp);

    // Extract float value from operation's attributes
    float constValue = 0.0f;
    if (auto attrs = constOp->getAttrs(); !attrs.empty()) {
      // Try to find a float attribute
      for (auto attr : attrs) {
        if (auto floatAttr = llvm::dyn_cast<FloatAttr>(attr.getValue())) {
          constValue = floatAttr.getValueAsDouble();
          break;
        }
      }
    }
    
    auto resultType =
        llvm::cast<RankedTensorType>(constOp.getResult().getType());

    // Create arith.constant for the scalar
    auto scalarConst = builder.create<arith::ConstantOp>(
        constOp.getLoc(), builder.getF32FloatAttr(constValue));

    // Create empty tensor
    Value init = builder.create<tensor::EmptyOp>(
        constOp.getLoc(), resultType.getShape(),
        resultType.getElementType());

    // Create linalg.fill to broadcast constant to tensor
    auto filled = builder.create<linalg::FillOp>(
        constOp.getLoc(), scalarConst.getResult(), init);

    // Replace tiny.constant with linalg result
    constOp.replaceAllUsesWith(filled.getResult(0));
    constOp.erase();
  });

  // Lower tiny.add operations
  module.walk([&](tinyml::AddOp addOp) {
    OpBuilder builder(addOp);

    Value lhs = addOp.getLhs();
    Value rhs = addOp.getRhs();

    auto resultType =
        llvm::cast<RankedTensorType>(addOp.getResult().getType());

    // Create empty tensor for output
    Value init = builder.create<tensor::EmptyOp>(
        addOp.getLoc(), resultType.getShape(),
        resultType.getElementType());

    // Create linalg.add
    auto linalgAdd = builder.create<linalg::AddOp>(
        addOp.getLoc(), TypeRange{resultType}, ValueRange{lhs, rhs},
        ValueRange{init});

    // Replace tiny.add with linalg result
    addOp.replaceAllUsesWith(linalgAdd.getResult(0));
    addOp.erase();
  });
}






};
} // namespace

std::unique_ptr<mlir::Pass> createTinyMLToLinalgPass() {
return std::make_unique<TinyMLToLinalgPass>();
}

// Register the pass with this MLIR version's allocator-based API.
static PassRegistration<TinyMLToLinalgPass> pass(
[]() -> std::unique_ptr<Pass> {
return std::make_unique<TinyMLToLinalgPass>();
});
