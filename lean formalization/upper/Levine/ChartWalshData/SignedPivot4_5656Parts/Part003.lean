import Levine.ChartWalshData.SignedPivot4_5656Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_5656

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 0 0

def blocks := masks 8 0 [
  ]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x51, fill 0x5c01⟩,
  ⟨fill 0x62, fill 0x6c22⟩,
  ⟨fill 0xa8, fill 0x2980⟩,
  ⟨fill 0x80, fill 0x5504⟩], [
  ⟨0, 1, fill 0x3a5c⟩,
  ⟨0, 2, fill 0x2e56⟩,
  ⟨1, 2, fill 0xf08⟩,
  ⟨1, 3, fill 0x13c1⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5656
