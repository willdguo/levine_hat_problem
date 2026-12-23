import Levine.ChartWalshData.SignedPivot4_5412Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_5412

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 1 0

def blocks := masks 8 1 [
  0xfd001d]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x6200e2, fill 0x43421d42⟩,
  ⟨fill 0x110011, fill 0x55415541⟩,
  ⟨fill 0x740080, fill 0x5d485e00⟩,
  ⟨fill 0xc00000, fill 0x7a600000⟩], [
  ⟨0, 1, fill 0x6544e28⟩,
  ⟨0, 2, fill 0xc21445d⟩,
  ⟨0, 3, fill 0x9cc0000⟩,
  ⟨1, 2, fill 0xc5e⟩,
  ⟨1, 3, fill 0x3c60000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5412
