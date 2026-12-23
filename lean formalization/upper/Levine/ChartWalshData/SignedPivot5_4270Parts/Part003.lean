import Levine.ChartWalshData.SignedPivot5_4270Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_4270

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0xbb]

def casesByBlock : System 6 :=
  ⟨![
  ⟨fill 0xf1, fill 0x5201⟩,
  ⟨fill 0x194, fill 0xc08⟩,
  ⟨fill 0xa0, fill 0x504⟩,
  ⟨fill 0xe0, fill 0x740⟩,
  ⟨fill 0x70, fill 0x310⟩,
  ⟨fill 0xc8, fill 0x7980⟩], [
  ⟨0, 2, fill 0x12f0⟩,
  ⟨1, 4, fill 0xcc4⟩,
  ⟨2, 4, fill 0x7cb⟩,
  ⟨2, 5, fill 0x153b⟩,
  ⟨3, 5, fill 0x61f⟩,
  ⟨4, 5, fill 0xb0f⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_4270
