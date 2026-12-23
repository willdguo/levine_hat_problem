import Levine.ChartWalshData.SignedPivot4_4465Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4465

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 1 0

def blocks := masks 8 1 [
  0xd20032]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x7100f1, fill 0x52052801⟩,
  ⟨fill 0xb400b4, fill 0x3280328⟩,
  ⟨fill 0x620062, fill 0x61226122⟩,
  ⟨fill 0x9000b0, fill 0x7a107b50⟩,
  ⟨fill 0xc00000, fill 0x7c000000⟩], [
  ⟨0, 1, fill 0x2802⟩,
  ⟨0, 2, fill 0x62980000⟩,
  ⟨0, 3, fill 0x28020000⟩,
  ⟨0, 4, fill 0x4a9a0000⟩,
  ⟨1, 2, fill 0x2711⟩,
  ⟨1, 3, fill 0xda5⟩,
  ⟨1, 4, fill 0x2b30000⟩,
  ⟨2, 3, fill 0xe89032c⟩,
  ⟨2, 4, fill 0x48290000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4465
