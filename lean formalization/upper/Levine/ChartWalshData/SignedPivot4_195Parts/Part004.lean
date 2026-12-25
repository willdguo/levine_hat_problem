import Levine.ChartWalshData.SignedPivot4_195Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_195

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 3 0

def blocks := masks 8 3 [
  0x5e005e0068006700e60053005100e1,
  0x8e]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0xb900b900b900b1005200b1005200d2, fill 0x6e816e816e8111016702110167022342⟩,
  ⟨fill 0x5a005a005a005200e400a400a4006c, fill 0x18821882188267023d483c283c280688⟩,
  ⟨fill 0x6400640064000800a0000800d00031, fill 0x7908790879087f8044507f8045245541⟩,
  ⟨fill 0xa400000092000000a8, fill 0x3c280000222200003bd0⟩,
  ⟨fill 0xc8, fill 0x3aa0⟩], [
  ⟨0, 1, fill 0x382c382c383815c044500000056502d1⟩,
  ⟨0, 2, fill 0x18a618a618b2111a0549000024680000⟩,
  ⟨0, 3, fill 0x15c00000110c00000000⟩,
  ⟨0, 4, fill 0x2d1⟩,
  ⟨1, 2, fill 0x28a528a528b11d4845a3222625c30000⟩,
  ⟨1, 3, fill 0xdc10000328100000863⟩,
  ⟨1, 4, fill 0xe03⟩,
  ⟨2, 3, fill 0x14530000212100000000⟩,
  ⟨2, 4, fill 0x45a⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_195
