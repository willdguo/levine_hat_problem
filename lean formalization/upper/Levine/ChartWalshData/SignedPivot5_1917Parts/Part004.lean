import Levine.ChartWalshData.SignedPivot5_1917Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_1917

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 2 0

def blocks := masks 9 2 [
  0x1a501a500a30033]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x1720172003100d1, fill 0x4302430255014041⟩,
  ⟨fill 0x31003101a401c4, fill 0x5501550148084948⟩,
  ⟨fill 0x8000800080088, fill 0x7f807f807f806b80⟩,
  ⟨fill 0x1a401a401720112, fill 0x4808480843024242⟩], [
  ⟨0, 1, fill 0x46c846c849d040c4⟩,
  ⟨0, 2, fill 0xc490c490a0a0000⟩,
  ⟨0, 3, fill 0x49d049d046e840c4⟩,
  ⟨1, 2, fill 0xa0a0a0a00004246⟩,
  ⟨1, 3, fill 0x49d049d049d00351⟩,
  ⟨2, 3, fill 0xc694158⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1917
