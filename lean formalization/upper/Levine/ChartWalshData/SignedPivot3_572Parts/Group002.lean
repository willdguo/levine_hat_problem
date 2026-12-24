import Levine.ChartWalshData.SignedPivot3_572Parts.Group001


namespace Levine.ChartWalshPrice.SignedPivot3_572

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 7 1 0

def blocks := masks 7 1 [
  0x4f006e]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x190011, fill 0x2ac15541⟩,
  ⟨fill 0x540054, fill 0x5e485e48⟩,
  ⟨fill 0x680060, fill 0x58e02760⟩], [
  ⟨0, 1, fill 0x10f60362⟩,
  ⟨0, 2, fill 0x125e125e⟩,
  ⟨1, 2, fill 0x2d71143⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_572
