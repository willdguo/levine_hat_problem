import Levine.ChartWalshData.SignedPivot5_1131Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_1131

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0x195]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x132, fill 0x7042⟩,
  ⟨fill 0x1d1, fill 0x4201⟩,
  ⟨fill 0x188, fill 0x6880⟩,
  ⟨fill 0x150, fill 0x1644⟩,
  ⟨fill 0x164, fill 0x6e08⟩], [
  ⟨0, 1, fill 0x630c⟩,
  ⟨0, 2, fill 0x4875⟩,
  ⟨0, 4, fill 0xb85⟩,
  ⟨1, 2, fill 0x630c⟩,
  ⟨2, 3, fill 0x37b⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1131
