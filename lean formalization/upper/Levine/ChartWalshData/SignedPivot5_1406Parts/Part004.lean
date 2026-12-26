import Levine.ChartWalshData.SignedPivot5_1406Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_1406

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0xd8]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x191, fill 0x1301⟩,
  ⟨fill 0x124, fill 0x3808⟩,
  ⟨fill 0x1c0, fill 0x4710⟩,
  ⟨fill 0x148, fill 0x3e80⟩], [
  ⟨0, 2, fill 0x1688⟩,
  ⟨0, 3, fill 0x734⟩,
  ⟨1, 2, fill 0x1801⟩,
  ⟨2, 3, fill 0xb0c⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1406
