import Levine.ChartWalshData.SignedPivot4_5444Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_5444

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 1 0

def blocks := masks 8 1 [
  0x240024,
  0xbb0079]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x820082, fill 0x22222222⟩,
  ⟨fill 0x400034, fill 0x2a047928⟩,
  ⟨fill 0x340050, fill 0x79282a10⟩], [
  ⟨0, 1, fill 0x28282a10⟩,
  ⟨0, 2, fill 0x2a042828⟩,
  ⟨1, 2, fill 0x22222222⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5444
