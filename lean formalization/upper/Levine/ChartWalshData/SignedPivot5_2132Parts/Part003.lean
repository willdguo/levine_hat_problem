import Levine.ChartWalshData.SignedPivot5_2132Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_2132

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0x63]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x31, fill 0x5501⟩,
  ⟨fill 0x64, fill 0x7908⟩,
  ⟨fill 0x1d2, fill 0x1d42⟩], [
  ⟨0, 1, fill 0xf12⟩,
  ⟨0, 2, fill 0x49a8⟩,
  ⟨1, 2, fill 0x4721⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2132
