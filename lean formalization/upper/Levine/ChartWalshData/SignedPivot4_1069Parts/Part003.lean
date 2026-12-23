import Levine.ChartWalshData.SignedPivot4_1069Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_1069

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

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x31, fill 0x5501⟩,
  ⟨fill 0xf2, fill 0x7122⟩,
  ⟨fill 0x24, fill 0x7828⟩,
  ⟨fill 0x88, fill 0x6d80⟩], [
  ⟨0, 1, fill 0x16f0⟩,
  ⟨0, 2, fill 0x13f2⟩,
  ⟨1, 2, fill 0x1b50⟩,
  ⟨1, 3, fill 0xc59⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1069
