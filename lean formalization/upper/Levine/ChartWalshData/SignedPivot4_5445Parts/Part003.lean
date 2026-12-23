import Levine.ChartWalshData.SignedPivot4_5445Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_5445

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
  ⟨fill 0x71, fill 0x7e01⟩,
  ⟨fill 0xc2, fill 0x1222⟩,
  ⟨fill 0x40, fill 0x2a04⟩,
  ⟨fill 0xe0, fill 0x7500⟩], [
  ⟨0, 1, fill 0x1e00⟩,
  ⟨0, 2, fill 0x37c8⟩,
  ⟨0, 3, fill 0x3056⟩,
  ⟨1, 2, fill 0x1b49⟩,
  ⟨1, 3, fill 0x16dd⟩,
  ⟨2, 3, fill 0x268b⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5445
