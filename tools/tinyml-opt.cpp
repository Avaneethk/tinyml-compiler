#include "TinyMLDialect.h"

#include "mlir/Dialect/Func/IR/FuncOps.h"
#include "mlir/Dialect/Linalg/IR/Linalg.h"
#include "mlir/Dialect/Tensor/IR/Tensor.h"
#include "mlir/InitAllPasses.h"
#include "mlir/Tools/mlir-opt/MlirOptMain.h"

using namespace mlir;

int main(int argc, char **argv) {
  //container that collects dialects (and other registrations) to be made available to the MLIRContext used by the driver.
  DialectRegistry registry;

  registry.insert<
      func::FuncDialect,
      linalg::LinalgDialect,
      tensor::TensorDialect,
      tinyml::TinyMLDialect>();

  registerAllPasses();

  return failed(MlirOptMain(
      argc,
      argv,
      "TinyML optimizer\n",
      registry));
}