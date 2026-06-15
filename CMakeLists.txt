cmake_minimum_required(VERSION 3.13)
project(TinyMLDialect LANGUAGES C CXX)

# -------------------------
# Find LLVM / MLIR
# -------------------------
find_package(LLVM REQUIRED CONFIG)
find_package(MLIR REQUIRED CONFIG)

list(APPEND CMAKE_MODULE_PATH "${LLVM_CMAKE_DIR}")
list(APPEND CMAKE_MODULE_PATH "${MLIR_CMAKE_DIR}")
include(AddLLVM)
include(AddMLIR)

# -------------------------
# Basic include dirs
# -------------------------
# Project headers
include_directories(${CMAKE_CURRENT_SOURCE_DIR}/include)

# Make generated headers visible to the compiler
include_directories(${CMAKE_BINARY_DIR})

# Fallback MLIR source include (adjust if your checkout is elsewhere)
set(MLIR_SRC_INCLUDE_DIR "/wrk/llvm-project/mlir/include" CACHE PATH "Path to MLIR source include dir")

# Expose LLVM/MLIR include dirs and compile defs if provided by find_package
if(DEFINED LLVM_INCLUDE_DIRS)
  include_directories(SYSTEM ${LLVM_INCLUDE_DIRS})
endif()

if(DEFINED MLIR_INCLUDE_DIRS)
  include_directories(SYSTEM ${MLIR_INCLUDE_DIRS})
else()
  include_directories(SYSTEM ${MLIR_SRC_INCLUDE_DIR})
endif()

if(DEFINED LLVM_DEFINITIONS)
  add_definitions(${LLVM_DEFINITIONS})
endif()

# -------------------------
# Locate mlir-tblgen
# -------------------------
find_program(MLIR_TABLEGEN_EXECUTABLE NAMES mlir-tblgen
  PATHS /wrk/llvm-project/build/bin ENV PATH)

if(NOT MLIR_TABLEGEN_EXECUTABLE)
  message(FATAL_ERROR "mlir-tblgen not found. Set PATH or adjust find_program.")
endif()

# -------------------------
# TableGen: .td -> generated .inc files
# -------------------------
set(TINYML_TD ${CMAKE_CURRENT_SOURCE_DIR}/lib/TinyMLOps.td)
set(GEN_H   ${CMAKE_BINARY_DIR}/TinyMLOps.h.inc)
set(GEN_CPP ${CMAKE_BINARY_DIR}/TinyMLOps.cpp.inc)

add_custom_command(
  OUTPUT ${GEN_H}
  COMMAND ${MLIR_TABLEGEN_EXECUTABLE}
          -gen-op-decls
          -dialect=tinyml
          -I ${MLIR_SRC_INCLUDE_DIR}
          ${TINYML_TD}
          -o ${GEN_H}
  DEPENDS ${TINYML_TD}
  COMMENT "Generating ${GEN_H} with mlir-tblgen"
  VERBATIM
)

add_custom_command(
  OUTPUT ${GEN_CPP}
  COMMAND ${MLIR_TABLEGEN_EXECUTABLE}
          -gen-op-defs
          -dialect=tinyml
          -I ${MLIR_SRC_INCLUDE_DIR}
          ${TINYML_TD}
          -o ${GEN_CPP}
  DEPENDS ${TINYML_TD}
  COMMENT "Generating ${GEN_CPP} with mlir-tblgen"
  VERBATIM
)

add_custom_target(TinyMLOpsIncGen DEPENDS ${GEN_H} ${GEN_CPP})

# -------------------------
# Build shared plugin
# -------------------------
add_library(TinyMLPasses SHARED
  lib/TinyMLDialect.cpp
  lib/TinyMLOpsGen.cpp   
  lib/TinyMLToLinalg.cpp
  lib/TinyMLPassPlugin.cpp
)

# Ensure TableGen runs before compiling the plugin
add_dependencies(TinyMLPasses TinyMLOpsIncGen)

# Include generated headers for this target
target_include_directories(TinyMLPasses PRIVATE ${CMAKE_BINARY_DIR})

target_include_directories(TinyMLPasses PRIVATE
  ${CMAKE_SOURCE_DIR}/lib
  /wrk/llvm-project/mlir/include
  /wrk/llvm-project/build/include
  /wrk/llvm-project/llvm/include 
)

# Ensure the target sees MLIR/LLVM include dirs and compile defs
if(DEFINED MLIR_INCLUDE_DIRS)
  target_include_directories(TinyMLPasses PRIVATE ${MLIR_INCLUDE_DIRS})
else()
  target_include_directories(TinyMLPasses PRIVATE ${MLIR_SRC_INCLUDE_DIR})
endif()

if(DEFINED LLVM_INCLUDE_DIRS)
  target_include_directories(TinyMLPasses PRIVATE ${LLVM_INCLUDE_DIRS})
endif()

if(DEFINED LLVM_DEFINITIONS)
  target_compile_definitions(TinyMLPasses PRIVATE ${LLVM_DEFINITIONS})
endif()

target_link_libraries(TinyMLPasses PRIVATE
  MLIRIR
  MLIRPass
  MLIRSupport
  MLIRFuncDialect
  MLIRLinalgDialect
  MLIRTensorDialect   
)

add_executable(tinyml-opt
  tools/tinyml-opt.cpp
)

target_link_libraries(tinyml-opt
  PRIVATE
    TinyMLPasses
    MLIROptLib
    MLIRRegisterAllPasses
    MLIRIR
    MLIRPass
    MLIRSupport
    MLIRFuncDialect
    MLIRLinalgDialect
    MLIRTensorDialect
)

# Output location and name
set_target_properties(TinyMLPasses PROPERTIES
  OUTPUT_NAME "TinyMLPasses"
  LIBRARY_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}"
  PREFIX ""  # optional: remove lib prefix; remove this line if you prefer libTinyMLPasses.so
)

# -------------------------
# Convenience: export compile commands
# -------------------------
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)
