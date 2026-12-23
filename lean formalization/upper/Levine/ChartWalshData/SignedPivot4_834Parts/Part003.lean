import Levine.ChartWalshData.SignedPivot4_834Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_834

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 0 0

def blocks := masks 8 0 [
  0xe7]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x31, fill 0x5501⟩,
  ⟨fill 0x92, fill 0x3842⟩,
  ⟨fill 0x44, fill 0x7948⟩,
  ⟨fill 0x60, fill 0x160⟩], [
  ⟨0, 1, fill 0x1148⟩,
  ⟨0, 2, fill 0x1122⟩,
  ⟨0, 3, fill 0x1148⟩,
  ⟨1, 2, fill 0x10f1⟩,
  ⟨1, 3, fill 0x1148⟩,
  ⟨2, 3, fill 0x1d3⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_834
