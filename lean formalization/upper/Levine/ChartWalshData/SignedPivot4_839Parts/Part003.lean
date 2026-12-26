import Levine.ChartWalshData.SignedPivot4_839Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_839

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 2 0

def blocks := masks 8 2 [
  0xae00460021]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0xf100f100310012, fill 0x3401340155016662⟩,
  ⟨fill 0xb2007200720084, fill 0x602670267021848⟩,
  ⟨fill 0x840084000800c8, fill 0x184818487f801e80⟩,
  ⟨fill 0xc800e0004400f1, fill 0x1e80615079483401⟩,
  ⟨fill 0xa0000000000000, fill 0x6060000000000000⟩], [
  ⟨0, 1, fill 0x31a813801801⟩,
  ⟨0, 2, fill 0x1c8200000a0a2d18⟩,
  ⟨0, 3, fill 0x392025a20d801688⟩,
  ⟨1, 2, fill 0x60110f118010000⟩,
  ⟨1, 3, fill 0x24c80d800000⟩,
  ⟨2, 3, fill 0x1273000000002712⟩,
  ⟨3, 4, fill 0x2159000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_839
