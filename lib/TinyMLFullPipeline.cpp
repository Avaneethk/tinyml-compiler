// lib/TinyMLFullPipeline.cpp
// Full transformation pipeline: TinyML → Linalg → Affine → SCF → CF → LLVM → RISC-V

#include "TinyMLToLinalg.h"
#include "TinyMLDialect.h"

#include "mlir/Dialect/Affine/Passes.h"
#include "mlir/Dialect/SCF/Transforms/Passes.h"
#include "mlir/Conversion/AffineToStandard/AffineToStandard.h"
#include "mlir/Conversion/SCFToControlFlow/SCFToControlFlow.h"
#include "mlir/Conversion/ConvertToLLVM/ConvertToLLVMPass.h"
#include "mlir/Conversion/LinalgToAffineLoops/LinalgToAffineLoops.h"
#include "mlir/Passes.h"
#include "mlir/Pass/PassManager.h"

namespace mlir::tinyml {

/// Create the full TinyML to LLVM pipeline
std::unique_ptr<Pass> createFullTinyMLPipelinePass() {
  struct FullPipelinePass : public PassWrapper<FullPipelinePass, OperationPass<ModuleOp>> {
    MLIR_DEFINE_EXPLICIT_INTERNAL_INLINE_TYPE_ID(FullPipelinePass)

    StringRef getArgument() const final { return "tinyml-full-pipeline"; }
    StringRef getDescription() const final {
      return "TinyML → Linalg → Affine → SCF → CF → LLVM";
    }

    void getDependentDialects(DialectRegistry &registry) const override {
      registry.insert<AffineDialect, scf::SCFDialect, cf::ControlFlowDialect,
                      LLVM::LLVMDialect>();
    }

    void runOnOperation() override {
      ModuleOp module = getOperation();
      MLIRContext *ctx = module.getContext();
      
      // Create nested pass managers for each level
      PassManager pm(ctx);

      // Level 1: TinyML → Linalg (CUSTOM)
      pm.addPass(createTinyMLToLinalgPass());

      // Level 2: Linalg → Affine (MLIR builtin)
      pm.addPass(createConvertLinalgToAffineLoopsPass());

      // Level 3: Affine Optimizations (MLIR builtin)
      pm.addPass(createAffineLoopFusionPass());
      // Optionally add tiling:
      // pm.addPass(createAffineLoopTilePass({32, 32}));

      // Level 4: Affine → SCF (MLIR builtin - THIS IS THE KEY PASS!)
      // This converts affine.for loops to scf.for
      pm.addPass(createLowerAffinePass());

      // Level 5: SCF → CF (MLIR builtin)
      // Converts structured control flow to unstructured (goto-style)
      pm.addPass(createConvertSCFToCFPass());

      // Level 6: CF + other → LLVM (MLIR builtin)
      pm.addPass(createConvertControlFlowToLLVMPass());
      pm.addPass(createConvertFuncToLLVMPass());
      pm.addPass(createReconcileUnrealizedCastsPass());

      if (failed(pm.run(module))) {
        signalPassFailure();
      }
    }
  };
  return std::make_unique<FullPipelinePass>();
}

}  // namespace mlir::tinyml
