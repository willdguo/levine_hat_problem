import Levine.ChartWalshData.SignedPivot4_4732Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_4732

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

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x31, fill 0x5401⟩,
  ⟨fill 0xc2, fill 0x602⟩,
  ⟨fill 0xd4, fill 0x1808⟩,
  ⟨fill 0xa8, fill 0x3a80⟩,
  ⟨fill 0x40, fill 0x2424⟩], [
  ⟨0, 1, fill 0x175c⟩,
  ⟨0, 3, fill 0x2216⟩,
  ⟨0, 4, fill 0x354a⟩,
  ⟨1, 2, fill 0x1801⟩,
  ⟨1, 3, fill 0x281c⟩,
  ⟨1, 4, fill 0x2741⟩,
  ⟨2, 4, fill 0x1801⟩,
  ⟨3, 4, fill 0xa0a⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4732
