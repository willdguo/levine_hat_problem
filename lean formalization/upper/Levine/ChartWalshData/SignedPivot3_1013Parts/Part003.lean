import Levine.ChartWalshData.SignedPivot3_1013Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot3_1013

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 7 1 0

def blocks := masks 7 1 [
  0x220006,
  0x6c006a]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x110011, fill 0x55415541⟩,
  ⟨fill 0x54001e, fill 0x7268618a⟩,
  ⟨fill 0x480028, fill 0x75847ae0⟩], [
  ⟨0, 1, fill 0x311440e0⟩,
  ⟨0, 2, fill 0x304a4196⟩,
  ⟨1, 2, fill 0x11434141⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1013
