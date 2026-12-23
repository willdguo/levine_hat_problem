import Levine.ChartWalshData.SignedPivot5_1665Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_1665

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  ]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x132, fill 0x7402⟩,
  ⟨fill 0xa4, fill 0x7e08⟩,
  ⟨fill 0x1c8, fill 0x6a80⟩,
  ⟨fill 0x80, fill 0x620⟩], [
  ⟨0, 1, fill 0x25f0⟩,
  ⟨0, 2, fill 0x2758⟩,
  ⟨0, 3, fill 0x1688⟩,
  ⟨1, 2, fill 0x2222⟩,
  ⟨1, 3, fill 0x1e00⟩,
  ⟨2, 3, fill 0xf5a⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1665
