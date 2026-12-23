import Levine.ChartWalshData.SignedPivot4_1068Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_1068

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 0 0

def blocks := masks 8 0 [
  0x24]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x51, fill 0x5041⟩,
  ⟨fill 0xd2, fill 0x7242⟩,
  ⟨fill 0x8, fill 0x7f80⟩,
  ⟨fill 0xe4, fill 0x6c08⟩,
  ⟨fill 0xc0, fill 0x1420⟩], [
  ⟨0, 2, fill 0x1458⟩,
  ⟨0, 3, fill 0x10e0⟩,
  ⟨0, 4, fill 0x1458⟩,
  ⟨1, 2, fill 0x2471⟩,
  ⟨1, 3, fill 0x2471⟩,
  ⟨1, 4, fill 0x2c1⟩,
  ⟨2, 3, fill 0x2432⟩,
  ⟨2, 4, fill 0x1e11⟩,
  ⟨3, 4, fill 0x1c93⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1068
