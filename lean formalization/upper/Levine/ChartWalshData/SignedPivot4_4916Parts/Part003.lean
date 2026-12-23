import Levine.ChartWalshData.SignedPivot4_4916Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4916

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

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x71, fill 0x5241⟩,
  ⟨fill 0x42, fill 0x6022⟩,
  ⟨fill 0x94, fill 0x6a28⟩,
  ⟨fill 0x68, fill 0x7880⟩], [
  ⟨0, 1, fill 0x43bc⟩,
  ⟨0, 2, fill 0x8a2⟩,
  ⟨0, 3, fill 0x4b1e⟩,
  ⟨1, 2, fill 0xb95⟩,
  ⟨1, 3, fill 0x4829⟩,
  ⟨2, 3, fill 0x337⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4916
