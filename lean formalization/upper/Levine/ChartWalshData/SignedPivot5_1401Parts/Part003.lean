import Levine.ChartWalshData.SignedPivot5_1401Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_1401

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0xed]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x172, fill 0x7f02⟩,
  ⟨fill 0x151, fill 0x4c01⟩,
  ⟨fill 0x1e4, fill 0x6708⟩,
  ⟨fill 0x1c0, fill 0x1f40⟩], [
  ⟨0, 2, fill 0x5a1⟩,
  ⟨0, 3, fill 0x65a0⟩,
  ⟨1, 2, fill 0xdf2⟩,
  ⟨1, 3, fill 0x452a⟩,
  ⟨2, 3, fill 0x2913⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1401
