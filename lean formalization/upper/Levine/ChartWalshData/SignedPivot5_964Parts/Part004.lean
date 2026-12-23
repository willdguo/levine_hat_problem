import Levine.ChartWalshData.SignedPivot5_964Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_964

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0x18e]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x152, fill 0x3d22⟩,
  ⟨fill 0xe4, fill 0x5d28⟩,
  ⟨fill 0x180, fill 0x7e00⟩], [
  ⟨0, 1, fill 0x6600⟩,
  ⟨0, 2, fill 0x44a8⟩,
  ⟨1, 2, fill 0x2423⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_964
