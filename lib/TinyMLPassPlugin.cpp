// lib/TinyMLPassPlugin.cpp
//PassPlugin.h: provides the PassPluginLibraryInfo type and helper macros used to implement the plugin entrypoint expected by mlir-opt and other MLIR tools.

#include "mlir/Tools/Plugins/PassPlugin.h"
#include "mlir/Dialect/Tensor/IR/Tensor.h"

#include "TinyMLToLinalg.h"

#if __has_include("LinalgToTinyML.h")
#include "LinalgToTinyML.h"
#define HAVE_LINALG_TO_TINYML 1
#else
#define HAVE_LINALG_TO_TINYML 0
#endif

#include "mlir/Pass/Pass.h"

using namespace mlir;

namespace {

void registerTinyMLPasses() {
    // Nothing to do.
    // TinyMLToLinalg.cpp already registers the pass via
    // static PassRegistration<TinyMLToLinalgPass>.
}

#if HAVE_LINALG_TO_TINYML
  PassRegistration(
      "mlir-to-tinyml",
      "Convert Linalg to TinyML",
      []() { return createLinalgToTinyMLPass(); });
#endif
}

// namespace

extern "C" LLVM_ATTRIBUTE_WEAK PassPluginLibraryInfo
mlirGetPassPluginInfo() {
  return {
      MLIR_PLUGIN_API_VERSION,
      "tinyml",
      LLVM_VERSION_STRING,
      registerTinyMLPasses};
}