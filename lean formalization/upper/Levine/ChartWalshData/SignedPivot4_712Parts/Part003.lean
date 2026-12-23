import Levine.ChartWalshData.SignedPivot4_712Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_712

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

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x31, fill 0x5501⟩,
  ⟨fill 0x72, fill 0x6702⟩,
  ⟨fill 0xa4, fill 0x7e08⟩], [
  ⟨0, 1, fill 0x1688⟩,
  ⟨0, 2, fill 0x7d2⟩,
  ⟨1, 2, fill 0x15a1⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_712
