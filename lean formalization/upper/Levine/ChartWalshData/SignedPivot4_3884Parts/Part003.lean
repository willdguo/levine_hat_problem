import Levine.ChartWalshData.SignedPivot4_3884Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_3884

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 1 0

def blocks := masks 8 1 [
  0xb2]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x1100d1, fill 0x55413161⟩,
  ⟨fill 0x620034, fill 0x60027808⟩,
  ⟨fill 0x3400e0, fill 0x78086444⟩,
  ⟨fill 0xe00000, fill 0x64440000⟩], [
  ⟨0, 1, fill 0x6054⟩,
  ⟨0, 2, fill 0x60547088⟩,
  ⟨0, 3, fill 0x70880000⟩,
  ⟨1, 2, fill 0x60013053⟩,
  ⟨1, 3, fill 0x60010000⟩,
  ⟨2, 3, fill 0x30620000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3884
