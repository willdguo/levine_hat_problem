import Levine.ChartWalshData.SignedPivot4_412Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_412

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 0 0

def blocks := masks 8 0 [
  0xae]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0xd9, fill 0xf81⟩,
  ⟨fill 0xfa, fill 0x3c82⟩,
  ⟨fill 0x64, fill 0x7908⟩], [
  ⟨0, 1, fill 0x1958⟩,
  ⟨0, 2, fill 0x1892⟩,
  ⟨1, 2, fill 0x9d1⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_412
