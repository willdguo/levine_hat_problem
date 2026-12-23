import Levine.ChartWalshData.SignedPivot4_5442Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_5442

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 1 0

def blocks := masks 8 1 [
  0xbb006a]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0xf100f1, fill 0x20412041⟩,
  ⟨fill 0xd40094, fill 0xc282628⟩,
  ⟨fill 0x8200c2, fill 0x38221222⟩,
  ⟨fill 0x680080, fill 0x54c45e44⟩,
  ⟨fill 0xd00000, fill 0x74500000⟩], [
  ⟨0, 1, fill 0x5360000⟩,
  ⟨0, 2, fill 0x236c21dc⟩,
  ⟨0, 3, fill 0x265a0000⟩,
  ⟨0, 4, fill 0x23460000⟩,
  ⟨1, 2, fill 0x3281⟩,
  ⟨1, 3, fill 0x5631322⟩,
  ⟨1, 4, fill 0x5630000⟩,
  ⟨2, 3, fill 0x23390261⟩,
  ⟨2, 4, fill 0x236c0000⟩,
  ⟨3, 4, fill 0x5490000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5442
