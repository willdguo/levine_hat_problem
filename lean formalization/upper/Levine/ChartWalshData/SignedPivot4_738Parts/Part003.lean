import Levine.ChartWalshData.SignedPivot4_738Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_738

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 2 0

def blocks := masks 8 2 [
  0x6a0021]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0xf100f100f10012, fill 0x4c014c014c016662⟩,
  ⟨fill 0xb200b200840084, fill 0x7e027e0260486048⟩,
  ⟨fill 0x84008400b200c8, fill 0x604860487e026680⟩,
  ⟨fill 0xc800c800e000f1, fill 0x6680668019504c01⟩,
  ⟨fill 0xa000a000c80080, fill 0x1860186066801830⟩], [
  ⟨0, 1, fill 0x6600660064826600⟩,
  ⟨0, 2, fill 0x6482648222082471⟩,
  ⟨0, 3, fill 0xf220f22000046c0⟩,
  ⟨0, 4, fill 0x4a1a0000⟩,
  ⟨1, 2, fill 0x6600660006012242⟩,
  ⟨1, 3, fill 0x2409240900004442⟩,
  ⟨1, 4, fill 0x42710000⟩,
  ⟨2, 3, fill 0x2270227000000f10⟩,
  ⟨2, 4, fill 0x923⟩,
  ⟨3, 4, fill 0x95b095b086b0000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_738
