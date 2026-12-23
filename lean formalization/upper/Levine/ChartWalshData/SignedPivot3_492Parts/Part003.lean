import Levine.ChartWalshData.SignedPivot3_492Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot3_492

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 7 3 0

def blocks := masks 7 3 [
  0xe000e000e000b0046004400030034,
  0x38]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x310031003100790072003200430031, fill 0x5401540154010581493267321d335401⟩,
  ⟨fill 0x3a003a003a00240008000800240072, fill 0x18b218b218b279387f807f8079384932⟩,
  ⟨fill 0x6c006c006c003a006400640040006c, fill 0x28b828b828b818b2573857382e0028b8⟩,
  ⟨fill 0x400040004000400000000000000040, fill 0x2e002e002e002e000000000000002e00⟩], [
  ⟨0, 1, fill 0x682035c115d2e000000⟩,
  ⟨0, 2, fill 0x16021602160207480bc031c1281c4602⟩,
  ⟨1, 2, fill 0x3801380138010bc0095621560c156801⟩,
  ⟨1, 3, fill 0x281c281c281c0c15000000000000281c⟩,
  ⟨2, 3, fill 0xc150c150c150c150000000000000c15⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_492
