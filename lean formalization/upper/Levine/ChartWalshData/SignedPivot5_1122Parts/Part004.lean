import Levine.ChartWalshData.SignedPivot5_1122Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_1122

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0x1a7]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x91, fill 0x5441⟩,
  ⟨fill 0x72, fill 0x6602⟩,
  ⟨fill 0x188, fill 0x7280⟩], [
  ⟨0, 1, fill 0x5280⟩,
  ⟨0, 2, fill 0x472a⟩,
  ⟨1, 2, fill 0x5521⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1122
