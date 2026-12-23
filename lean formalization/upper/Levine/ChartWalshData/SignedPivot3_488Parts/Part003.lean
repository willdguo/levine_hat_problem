import Levine.ChartWalshData.SignedPivot3_488Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot3_488

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 7 2 0

def blocks := masks 7 2 [
  0x4f004b00030042]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x39003900730031, fill 0x2b812b8118035401⟩,
  ⟨fill 0x42005c00540024, fill 0x4c022d8852087938⟩,
  ⟨fill 0x54004200080042, fill 0x52084c027f804c02⟩,
  ⟨fill 0x68006800600000, fill 0x54a454a42b240000⟩], [
  ⟨0, 1, fill 0x29c08961a804c82⟩,
  ⟨0, 2, fill 0x8960c881b545888⟩,
  ⟨0, 3, fill 0xa0a0c8819c80000⟩,
  ⟨1, 2, fill 0x4a140c151b545481⟩,
  ⟨1, 3, fill 0x4888048313c10000⟩,
  ⟨2, 3, fill 0x42820c880a090000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_488
