module {
  func.func @main(%arg0: tensor<2x8xf32>, %arg1: tensor<8x8xf32>) -> tensor<2x8xf32> {
    %0 = tensor.empty() : tensor<2x8xf32>
    %1 = linalg.matmul ins(%arg0, %arg1 : tensor<2x8xf32>, tensor<8x8xf32>) outs(%0 : tensor<2x8xf32>) -> tensor<2x8xf32>
    return %1 : tensor<2x8xf32>
  }
}

