import Levine.ChartWalshData.SignedPivot5_1037Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_1037

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 1 0

def blocks := masks 9 1 [
  0x790078]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0xd20031, fill 0x6d025541⟩,
  ⟨fill 0x6400d2, fill 0x79086d02⟩,
  ⟨fill 0x1710064, fill 0x34417908⟩], [
  ⟨0, 1, fill 0x34351b9c⟩,
  ⟨0, 2, fill 0x31a80f96⟩,
  ⟨1, 2, fill 0x25a21515⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1037
