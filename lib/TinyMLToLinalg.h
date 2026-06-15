// lib/TinyMLToLinalg.h
#pragma once

#include "mlir/Pass/Pass.h"
#include <memory>

/// Factory used by the plugin to create the pass instance.
std::unique_ptr<mlir::Pass> createTinyMLToLinalgPass();
