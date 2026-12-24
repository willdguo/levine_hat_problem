import Levine.ChartWalshData.SignedPivot4_798Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_798

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 0 0

def blocks := masks 8 0 [
  0x6a]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x39, fill 0x2a81⟩,
  ⟨fill 0xe4, fill 0x3d08⟩,
  ⟨fill 0x7a, fill 0x1882⟩], [
  ⟨0, 1, fill 0x18e2⟩,
  ⟨0, 2, fill 0x3868⟩,
  ⟨1, 2, fill 0x28e1⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_798
