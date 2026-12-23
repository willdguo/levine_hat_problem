import Levine.ChartWalshData.SignedPivot5_4148Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_4148

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0x1b5]

def casesByBlock : System 6 :=
  ⟨![
  ⟨fill 0xa2, fill 0x6002⟩,
  ⟨fill 0xf1, fill 0x5201⟩,
  ⟨fill 0x8, fill 0x7f80⟩,
  ⟨fill 0xb4, fill 0x7e08⟩,
  ⟨fill 0xe0, fill 0x740⟩,
  ⟨fill 0x1c0, fill 0x5720⟩], [
  ⟨0, 1, fill 0x62d8⟩,
  ⟨0, 2, fill 0x30d⟩,
  ⟨0, 5, fill 0x61d5⟩,
  ⟨1, 2, fill 0x216a⟩,
  ⟨1, 4, fill 0x13b0⟩,
  ⟨1, 5, fill 0x4252⟩,
  ⟨2, 4, fill 0x1835⟩,
  ⟨2, 5, fill 0x2802⟩,
  ⟨3, 4, fill 0xb85⟩,
  ⟨3, 5, fill 0xb85⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_4148
