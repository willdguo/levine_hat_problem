import Levine.ChartWalshData.SignedPivot5_1398Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_1398

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 1 0

def blocks := masks 9 1 [
  0x1740066,
  0x6a0178]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xd90191, fill 0x2d814141⟩,
  ⟨fill 0x16400b2, fill 0x6b086042⟩,
  ⟨fill 0x1480124, fill 0x6cc06a48⟩,
  ⟨fill 0xe0, fill 0x760⟩], [
  ⟨0, 1, fill 0x48e02140⟩,
  ⟨0, 2, fill 0x492a22b6⟩,
  ⟨0, 3, fill 0x42dc⟩,
  ⟨1, 2, fill 0x9a10000⟩,
  ⟨1, 3, fill 0x4141⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1398
