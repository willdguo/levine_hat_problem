import Levine.ChartWalshData.SignedPivot5_3039Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_3039

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0x94]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x1f1, fill 0x7821⟩,
  ⟨fill 0x122, fill 0x4c22⟩,
  ⟨fill 0x108, fill 0x5580⟩], [
  ⟨0, 1, fill 0x5490⟩,
  ⟨0, 2, fill 0x4422⟩,
  ⟨1, 2, fill 0x5039⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3039
