import Levine.ChartWalshData.SignedPivot3_307Parts.Group001


namespace Levine.ChartWalshPrice.SignedPivot3_307

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 7 0 0

def blocks := masks 7 0 [
  0x16]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x61, fill 0x5011⟩,
  ⟨fill 0x32, fill 0x6612⟩,
  ⟨fill 0x8, fill 0x7f80⟩], [
  ⟨0, 1, fill 0x5280⟩,
  ⟨0, 2, fill 0x421a⟩,
  ⟨1, 2, fill 0x5011⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_307
