import Levine.ChartWalshData.SignedPivot4_1228Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_1228

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 0 0

def blocks := masks 8 0 [
  0x8b]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0xf1, fill 0x7901⟩,
  ⟨fill 0x24, fill 0x7828⟩,
  ⟨fill 0xb2, fill 0x4c22⟩,
  ⟨fill 0x40, fill 0x610⟩,
  ⟨fill 0xc8, fill 0x5380⟩], [
  ⟨0, 1, fill 0x9a0⟩,
  ⟨0, 2, fill 0x18a8⟩,
  ⟨1, 2, fill 0x1cd0⟩,
  ⟨1, 3, fill 0x682⟩,
  ⟨1, 4, fill 0x351⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1228
