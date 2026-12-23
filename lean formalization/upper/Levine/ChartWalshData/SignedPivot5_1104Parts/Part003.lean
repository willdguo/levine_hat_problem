import Levine.ChartWalshData.SignedPivot5_1104Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_1104

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0x1a8]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xb1, fill 0x4401⟩,
  ⟨fill 0x192, fill 0x5d22⟩,
  ⟨fill 0xa4, fill 0x6928⟩,
  ⟨fill 0x40, fill 0x540⟩], [
  ⟨0, 1, fill 0x47b8⟩,
  ⟨0, 2, fill 0x4672⟩,
  ⟨0, 3, fill 0x4792⟩,
  ⟨1, 2, fill 0x4141⟩,
  ⟨1, 3, fill 0x47b8⟩,
  ⟨2, 3, fill 0x733⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1104
