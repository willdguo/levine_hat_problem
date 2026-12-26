import Levine.ChartWalshData.SignedPivot5_1637Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_1637

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0x1ac]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x131, fill 0x7f01⟩,
  ⟨fill 0xb2, fill 0x6202⟩,
  ⟨fill 0x1e4, fill 0x5708⟩,
  ⟨fill 0x160, fill 0x2b40⟩], [
  ⟨0, 2, fill 0x2b90⟩,
  ⟨0, 3, fill 0x47b0⟩,
  ⟨1, 2, fill 0x23f1⟩,
  ⟨1, 3, fill 0x4319⟩,
  ⟨2, 3, fill 0xd31⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1637
