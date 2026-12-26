import Levine.ChartWalshData.SignedPivot5_1462Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_1462

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0xe3]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0xf1, fill 0x4021⟩,
  ⟨fill 0x1a4, fill 0x4808⟩,
  ⟨fill 0x1c8, fill 0x4e80⟩,
  ⟨fill 0x192, fill 0x5622⟩,
  ⟨fill 0xa0, fill 0x1430⟩], [
  ⟨0, 1, fill 0x4830⟩,
  ⟨0, 2, fill 0xc5a⟩,
  ⟨0, 3, fill 0x40b8⟩,
  ⟨0, 4, fill 0x446a⟩,
  ⟨1, 3, fill 0x4830⟩,
  ⟨1, 4, fill 0x4803⟩,
  ⟨2, 3, fill 0xc69⟩,
  ⟨2, 4, fill 0xc69⟩,
  ⟨3, 4, fill 0x4e1⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1462
