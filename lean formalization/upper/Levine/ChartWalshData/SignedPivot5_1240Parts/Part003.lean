import Levine.ChartWalshData.SignedPivot5_1240Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_1240

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0x161]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x72, fill 0x6602⟩,
  ⟨fill 0xe4, fill 0x7d08⟩,
  ⟨fill 0x1a0, fill 0x2f20⟩], [
  ⟨0, 1, fill 0x7e0⟩,
  ⟨0, 2, fill 0x4589⟩,
  ⟨1, 2, fill 0x4692⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1240
