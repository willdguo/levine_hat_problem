import Levine.ChartWalshData.SignedPivot3_667Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot3_667

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 7 0 0

def blocks := masks 7 0 [
  0x52]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x74, fill 0x6d08⟩,
  ⟨fill 0x8, fill 0x7f80⟩,
  ⟨fill 0x62, fill 0x7302⟩,
  ⟨fill 0x50, fill 0x1410⟩], [
  ⟨0, 1, fill 0x1723⟩,
  ⟨0, 2, fill 0x7b1⟩,
  ⟨0, 3, fill 0x15a1⟩,
  ⟨1, 2, fill 0x1139⟩,
  ⟨1, 3, fill 0x140a⟩,
  ⟨2, 3, fill 0x15a1⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_667
