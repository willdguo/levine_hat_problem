import Levine.ChartWalshData.SignedPivot3_1244Parts.Group001


namespace Levine.ChartWalshPrice.SignedPivot3_1244

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 7 0 0

def blocks := masks 7 0 [
  0x58]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x19, fill 0x2a81⟩,
  ⟨fill 0x22, fill 0x6742⟩,
  ⟨fill 0x3c, fill 0x688⟩], [
  ⟨0, 1, fill 0x698⟩,
  ⟨0, 2, fill 0x2612⟩,
  ⟨1, 2, fill 0x2291⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1244
