import Levine.ChartWalshData.SignedPivot4_477Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_477

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 0 0

def blocks := masks 8 0 [
  0xcc]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xd1, fill 0x6c01⟩,
  ⟨fill 0xf2, fill 0x5f02⟩,
  ⟨fill 0xa4, fill 0x4048⟩,
  ⟨fill 0xc0, fill 0x3950⟩], [
  ⟨0, 1, fill 0x6108⟩,
  ⟨0, 2, fill 0x4470⟩,
  ⟨0, 3, fill 0x1ca⟩,
  ⟨1, 2, fill 0x4470⟩,
  ⟨1, 3, fill 0x2049⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_477
