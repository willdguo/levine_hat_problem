import Levine.ChartWalshData.SignedPivot4_808Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_808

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
  ⟨fill 0xf1, fill 0x1801⟩,
  ⟨fill 0xb2, fill 0x2a02⟩,
  ⟨fill 0x84, fill 0x3448⟩,
  ⟨fill 0xa0, fill 0x4c60⟩], [
  ⟨0, 1, fill 0x3920⟩,
  ⟨0, 2, fill 0x20f2⟩,
  ⟨0, 3, fill 0x19d2⟩,
  ⟨1, 2, fill 0x10f1⟩,
  ⟨1, 3, fill 0x29d1⟩,
  ⟨2, 3, fill 0x3003⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_808
