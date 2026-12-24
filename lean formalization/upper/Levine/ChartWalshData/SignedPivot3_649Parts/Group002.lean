import Levine.ChartWalshData.SignedPivot3_649Parts.Group001


namespace Levine.ChartWalshPrice.SignedPivot3_649

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 7 0 0

def blocks := masks 7 0 [
  0xa]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x11, fill 0x5541⟩,
  ⟨fill 0x74, fill 0x708⟩,
  ⟨fill 0x6a, fill 0x6682⟩], [
  ⟨0, 1, fill 0x4622⟩,
  ⟨0, 2, fill 0x71c⟩,
  ⟨1, 2, fill 0x4515⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_649
