import Levine.ChartWalshData.SignedPivot5_3336Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_3336

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 2 0

def blocks := masks 9 2 [
  0x5301e701e70193,
  0xfb001b0074,
  0x188]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x7400f900f1016a, fill 0x79080b8174014c82⟩,
  ⟨fill 0x108016a016a0180, fill 0x2b804c824c827424⟩,
  ⟨fill 0x162017c017c017c, fill 0x3302528852885288⟩], [
  ⟨0, 1, fill 0x1713429850985098⟩,
  ⟨0, 2, fill 0xb91489244925454⟩,
  ⟨1, 2, fill 0x1d190af154714492⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3336
