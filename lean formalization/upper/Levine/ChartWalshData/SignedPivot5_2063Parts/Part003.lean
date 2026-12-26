import Levine.ChartWalshData.SignedPivot5_2063Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_2063

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0x177]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x1b2, fill 0x3202⟩,
  ⟨fill 0x148, fill 0x2c80⟩,
  ⟨fill 0xb0, fill 0x644⟩,
  ⟨fill 0x1a0, fill 0x5460⟩], [
  ⟨0, 2, fill 0x31a8⟩,
  ⟨0, 3, fill 0x239c⟩,
  ⟨1, 2, fill 0x245b⟩,
  ⟨1, 3, fill 0x245b⟩,
  ⟨2, 3, fill 0x1688⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2063
