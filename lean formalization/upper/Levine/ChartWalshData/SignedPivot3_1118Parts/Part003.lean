import Levine.ChartWalshData.SignedPivot3_1118Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot3_1118

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 7 0 0

def blocks := masks 7 0 [
  0x17]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x11, fill 0x5561⟩,
  ⟨fill 0x52, fill 0x6042⟩,
  ⟨fill 0x8, fill 0x7f80⟩], [
  ⟨0, 1, fill 0x618c⟩,
  ⟨0, 2, fill 0x6046⟩,
  ⟨1, 2, fill 0x4141⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1118
