func.func @sum(%input: tensor<3xf32>) -> tensor<f32> {
  %i0 = arith.constant 0 : index
  %i1 = arith.constant 1 : index
  %i2 = arith.constant 2 : index

  %init = arith.constant 1.0 : f32

  %a = tensor.extract %input[%i0] : tensor<3xf32>
  %b = tensor.extract %input[%i1] : tensor<3xf32>
  %c = tensor.extract %input[%i2] : tensor<3xf32>

  %s0 = arith.addf %b, %c : f32
  %s1 = arith.addf %a, %s0 : f32
  %s2 = arith.addf %init, %s1 : f32

  %empty = tensor.empty() : tensor<f32>
  %result = tensor.insert %s2 into %empty[] : tensor<f32>
  func.return %result : tensor<f32>
}
