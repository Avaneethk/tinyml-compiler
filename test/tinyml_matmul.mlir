module {
  func.func @main(%a: tensor<2x8xf32>, %b: tensor<8x8xf32>)
      -> tensor<2x8xf32> {

    %0 = tinyml.matmul %a, %b
         : tensor<2x8xf32>, tensor<8x8xf32> -> tensor<2x8xf32>

    func.return %0 : tensor<2x8xf32>
  }
}