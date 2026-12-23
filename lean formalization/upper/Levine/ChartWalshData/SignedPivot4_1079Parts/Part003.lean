import Levine.ChartWalshData.SignedPivot4_1079Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_1079

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 0 0

def blocks := masks 8 0 [
  0x25]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x92, fill 0x7f42⟩,
  ⟨fill 0x31, fill 0x5501⟩,
  ⟨fill 0xa4, fill 0x6108⟩,
  ⟨fill 0x80, fill 0x1920⟩], [
  ⟨0, 1, fill 0x2828⟩,
  ⟨0, 2, fill 0xc31⟩,
  ⟨0, 3, fill 0x2419⟩,
  ⟨1, 2, fill 0x25a2⟩,
  ⟨1, 3, fill 0xd8a⟩,
  ⟨2, 3, fill 0x2993⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1079
