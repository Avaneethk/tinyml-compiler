#pragma once

#include "mlir/IR/Dialect.h"

namespace mlir {
namespace tinyml {

/// This class defines the TinyML dialect. The dialect inherits from mlir::Dialect, which provides the basic functionality for defining a dialect in MLIR. The Tiny
/*
A C++ class representing the TinyML dialect. It inherits from mlir::Dialect

A Dialect object:

groups operations, types, attributes, and interfaces that belong to the dialect,

provides parsing/printing hooks,

can register operations and types with an MLIRContext.

*/


class TinyMLDialect : public Dialect {
public:
  //A constructor that takes a pointer to an MLIRContext.
  //Without explicit, a single‑argument constructor can be used to implicitly convert a value of the constructor’s parameter type into an instance of the class. That can lead to surprising code and subtle bugs.
  /*
  Inside the .cpp you will usually see the constructor:
  */
  
  explicit TinyMLDialect(MLIRContext *ctx);

  //Return the dialect namespace string.
  //Returns the dialect namespace string used in textual IR and for dialect lookup.
  static StringRef getDialectNamespace() { return "tinyml"; }
};

} // namespace tinyml
} // namespace mlir
