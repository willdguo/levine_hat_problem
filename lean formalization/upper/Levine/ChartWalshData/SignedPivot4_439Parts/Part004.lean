import Levine.ChartWalshData.SignedPivot4_439Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_439

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 3 0

def blocks := masks 8 3 [
  0x48002700c4006400e3006200c20032,
  0xdc0028]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x5900b100d1009100a4009100d900b9, fill 0x2b815321524153117e0853112dc12ca1⟩,
  ⟨fill 0x7a007200f2007200080064002c0044, fill 0x18826702614267027f80791807c87928⟩,
  ⟨fill 0xa400080008000800f20008001800f8, fill 0x7e087f807f807f8061427f807f8478a4⟩,
  ⟨fill 0xa4000000a400c00000000000c0, fill 0x7e0800007e080710000000000710⟩], [
  ⟨0, 1, fill 0x1a4816884380168822120bc00ab610a6⟩,
  ⟨0, 2, fill 0x18b20000417a000023a0093a02fa1472⟩,
  ⟨0, 3, fill 0x792000007a223a0000000000000⟩,
  ⟨1, 2, fill 0xac11801427118012138035308c101b2⟩,
  ⟨1, 3, fill 0xbc000000bc0032a000000000000⟩,
  ⟨2, 3, fill 0x23a0000000000549⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_439
