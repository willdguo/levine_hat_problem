import Levine.ChartWalshData.SignedPivot6_552Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot6_552

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 10 3 0

def blocks := masks 10 3 [
  0x3a603a603a601c60091014302e20122,
  0x238023800b80098023802e5014400e4,
  0x980098]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x212021200d200b200b2005103d201b1, fill 0x26422642634262026202544133424111⟩,
  ⟨fill 0x840084014402d0022401c8024400b2, fill 0x7c487c486948450438086a8039486202⟩,
  ⟨fill 0x2c802c801c803400031008401c80124, fill 0x3a803a806a80511055017c486a806808⟩,
  ⟨fill 0x1240308011200000360, fill 0x68082f80764200005140⟩,
  ⟨fill 0x2c800000000000002c8, fill 0x3a800000000000003a80⟩], [
  ⟨0, 1, fill 0x2a802a802a8061a070a400002a8061a0⟩,
  ⟨0, 2, fill 0x286928692869118511bc40f0286961a0⟩,
  ⟨0, 3, fill 0x4a74611840f000000000⟩,
  ⟨0, 4, fill 0x18590000000000000000⟩,
  ⟨1, 2, fill 0x22632263226300004192427222634a65⟩,
  ⟨1, 3, fill 0x61a03136487800001185⟩,
  ⟨1, 4, fill 0x1848⟩,
  ⟨2, 3, fill 0x1185502e0a6100001185⟩,
  ⟨2, 4, fill 0x1242⟩,
  ⟨3, 4, fill 0x12530000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_552
