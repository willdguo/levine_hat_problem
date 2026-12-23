import Levine.ChartWalshData.SignedPivot5_408Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_408

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0x53,
  0x128]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x1b1, fill 0x4141⟩,
  ⟨fill 0x124, fill 0x6948⟩,
  ⟨fill 0x92, fill 0x6342⟩,
  ⟨fill 0x188, fill 0x6b80⟩], [
  ⟨0, 1, fill 0x1e0⟩,
  ⟨0, 2, fill 0x1e0⟩,
  ⟨1, 2, fill 0xa45⟩,
  ⟨1, 3, fill 0x362⟩,
  ⟨2, 3, fill 0x968⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_408
