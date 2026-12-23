import Levine.ChartWalshData.SignedPivot5_899Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_899

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 1 0

def blocks := masks 9 1 [
  0x1c60162,
  0x84,
  0x119]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x1710071, fill 0x14415401⟩,
  ⟨fill 0x920150, fill 0x72424104⟩,
  ⟨fill 0x1480112, fill 0x3e802622⟩,
  ⟨fill 0xe4, fill 0x6d08⟩,
  ⟨fill 0x148, fill 0x3e80⟩], [
  ⟨0, 1, fill 0x16880000⟩,
  ⟨0, 2, fill 0x124a640c⟩,
  ⟨0, 3, fill 0x3480⟩,
  ⟨1, 2, fill 0x14614111⟩,
  ⟨2, 3, fill 0x715⟩,
  ⟨3, 4, fill 0x1203⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_899
