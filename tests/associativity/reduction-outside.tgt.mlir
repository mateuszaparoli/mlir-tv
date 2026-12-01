func.func @sum(%input: tensor<3xf32>) -> tensor<f32> {
  %c0 = arith.constant 0 : index
  %c1 = arith.constant 1 : index
  %c2 = arith.constant 2 : index
  %init = arith.constant -0.0 : f32
  %one = arith.constant 1.0 : f32

  %a = tensor.extract %input[%c0] : tensor<3xf32>
  %b = tensor.extract %input[%c1] : tensor<3xf32>
  %c = tensor.extract %input[%c2] : tensor<3xf32>

  %first = arith.addf %init, %a : f32
  %bc = arith.addf %b, %c : f32
  %sum = arith.addf %first, %bc : f32

  %invalid = arith.addf %sum, %one : f32

  %empty = tensor.empty() : tensor<f32>
  %result = tensor.insert %invalid into %empty[] : tensor<f32>
  func.return %result : tensor<f32>
}
