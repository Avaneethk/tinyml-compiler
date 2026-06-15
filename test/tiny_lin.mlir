module {
  func.func @test_add_constant() -> tensor<2x3xf32> {
    // Create two constant tensors
    %c1 = "tinyml.constant"() {"value" = 2.5 : f32} : () -> tensor<2x3xf32>
    %c2 = "tinyml.constant"() {"value" = 3.5 : f32} : () -> tensor<2x3xf32>
    
    // Add them
    %result = "tinyml.add"(%c1, %c2) : (tensor<2x3xf32>, tensor<2x3xf32>) -> tensor<2x3xf32>
    
    return %result : tensor<2x3xf32>
  }
}