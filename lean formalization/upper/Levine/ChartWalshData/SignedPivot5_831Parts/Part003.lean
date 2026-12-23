import Levine.ChartWalshData.SignedPivot5_831Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_831

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 1 0

def blocks := masks 9 1 [
  0x5400d2]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x1d20071, fill 0xb425401⟩,
  ⟨fill 0x880124, fill 0x73801808⟩,
  ⟨fill 0x1640008, fill 0x19487f80⟩,
  ⟨fill 0x90, fill 0xc04⟩], [
  ⟨0, 1, fill 0x11691c82⟩,
  ⟨0, 2, fill 0x1385146e⟩,
  ⟨0, 3, fill 0x1c82⟩,
  ⟨1, 2, fill 0x3621865⟩,
  ⟨1, 3, fill 0x1c82⟩,
  ⟨2, 3, fill 0xc0b⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_831
