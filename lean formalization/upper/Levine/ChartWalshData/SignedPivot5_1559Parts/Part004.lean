import Levine.ChartWalshData.SignedPivot5_1559Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_1559

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0x1c9]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x172, fill 0x4f02⟩,
  ⟨fill 0xe4, fill 0x7b08⟩,
  ⟨fill 0x1f1, fill 0x7e01⟩], [
  ⟨0, 1, fill 0x1671⟩,
  ⟨0, 2, fill 0x13d8⟩,
  ⟨1, 2, fill 0x7d2⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1559
