import Levine.ChartWalshData.SignedPivot4_5584Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_5584

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 0 0

def blocks := masks 8 0 [
  0xc2]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xd1, fill 0x4941⟩,
  ⟨fill 0x34, fill 0x7908⟩,
  ⟨fill 0xa2, fill 0x7102⟩,
  ⟨fill 0xc0, fill 0x1c00⟩], [
  ⟨0, 1, fill 0xd96⟩,
  ⟨0, 2, fill 0x199c⟩,
  ⟨0, 3, fill 0x199c⟩,
  ⟨1, 2, fill 0x1595⟩,
  ⟨1, 3, fill 0x1803⟩,
  ⟨2, 3, fill 0x199c⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5584
