import Levine.ChartWalshData.SignedPivot5_2474Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_2474

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0xb8]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x72, fill 0x6702⟩,
  ⟨fill 0x144, fill 0x2148⟩,
  ⟨fill 0xa0, fill 0x2460⟩], [
  ⟨0, 1, fill 0x2471⟩,
  ⟨0, 2, fill 0x2159⟩,
  ⟨1, 2, fill 0x2516⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2474
