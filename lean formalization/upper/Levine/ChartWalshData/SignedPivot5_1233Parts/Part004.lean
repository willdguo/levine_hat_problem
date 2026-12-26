import Levine.ChartWalshData.SignedPivot5_1233Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_1233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0x5e]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x151, fill 0x4c01⟩,
  ⟨fill 0x1e4, fill 0x6408⟩,
  ⟨fill 0x118, fill 0x6684⟩,
  ⟨fill 0x180, fill 0x1c10⟩,
  ⟨fill 0xc8, fill 0x7ac0⟩], [
  ⟨0, 1, fill 0x2d00⟩,
  ⟨0, 2, fill 0x208a⟩,
  ⟨0, 3, fill 0x5500⟩,
  ⟨0, 4, fill 0x11b6⟩,
  ⟨1, 3, fill 0x4d01⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1233
