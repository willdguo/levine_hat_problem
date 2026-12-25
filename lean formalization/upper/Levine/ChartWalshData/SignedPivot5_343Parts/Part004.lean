import Levine.ChartWalshData.SignedPivot5_343Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_343

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0x1c6,
  0x1fa]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x5a, fill 0x1982⟩,
  ⟨fill 0x18, fill 0x7f84⟩,
  ⟨fill 0x64, fill 0x7808⟩,
  ⟨fill 0x140, fill 0x4540⟩], [
  ⟨0, 1, fill 0x2d20⟩,
  ⟨0, 2, fill 0x2954⟩,
  ⟨0, 3, fill 0xd3c⟩,
  ⟨1, 2, fill 0x4862⟩,
  ⟨1, 3, fill 0x412a⟩,
  ⟨2, 3, fill 0x4934⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_343
