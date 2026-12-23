import Levine.ChartWalshData.SignedPivot4_876Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_876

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
  ⟨fill 0x31, fill 0x5501⟩,
  ⟨fill 0x72, fill 0x6702⟩,
  ⟨fill 0x8, fill 0x7f80⟩,
  ⟨fill 0x80, fill 0x7c10⟩], [
  ⟨0, 1, fill 0x1688⟩,
  ⟨0, 2, fill 0xa72⟩,
  ⟨0, 3, fill 0xda0⟩,
  ⟨1, 2, fill 0x1801⟩,
  ⟨1, 3, fill 0xda0⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_876
