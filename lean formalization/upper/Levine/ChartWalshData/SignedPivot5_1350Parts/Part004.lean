import Levine.ChartWalshData.SignedPivot5_1350Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_1350

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0x1e9]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x72, fill 0x6602⟩,
  ⟨fill 0x1e4, fill 0x2c08⟩,
  ⟨fill 0x51, fill 0x5501⟩,
  ⟨fill 0x108, fill 0x3a80⟩], [
  ⟨0, 1, fill 0x4c80⟩,
  ⟨0, 2, fill 0x3460⟩,
  ⟨0, 3, fill 0x1879⟩,
  ⟨1, 2, fill 0x6482⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1350
