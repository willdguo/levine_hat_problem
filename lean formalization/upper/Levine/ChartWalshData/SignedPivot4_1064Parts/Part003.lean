import Levine.ChartWalshData.SignedPivot4_1064Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_1064

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 0 0

def blocks := masks 8 0 [
  0xe9]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x72, fill 0x6322⟩,
  ⟨fill 0xa4, fill 0x7328⟩,
  ⟨fill 0x31, fill 0x5501⟩,
  ⟨fill 0x88, fill 0x7480⟩], [
  ⟨0, 2, fill 0x20a0⟩,
  ⟨0, 3, fill 0x161⟩,
  ⟨1, 2, fill 0x1472⟩,
  ⟨1, 3, fill 0x1472⟩,
  ⟨2, 3, fill 0x3148⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1064
