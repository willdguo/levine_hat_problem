import Levine.ChartWalshData.SignedPivot6_39Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot6_39

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 10 0 0

def blocks := masks 10 0 [
  0x73,
  0x3b4]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x1f1, fill 0x5221⟩,
  ⟨fill 0x92, fill 0x6622⟩,
  ⟨fill 0x250, fill 0x3824⟩], [
  ⟨0, 1, fill 0x3034⟩,
  ⟨0, 2, fill 0x2262⟩,
  ⟨1, 2, fill 0x1261⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_39
