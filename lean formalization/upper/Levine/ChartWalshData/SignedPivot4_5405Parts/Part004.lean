import Levine.ChartWalshData.SignedPivot4_5405Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_5405

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 1 0

def blocks := masks 8 1 [
  0x360034]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x650065, fill 0x8290829⟩,
  ⟨fill 0xa20096, fill 0x3922400a⟩,
  ⟨fill 0x540054, fill 0x5c2c5c2c⟩,
  ⟨fill 0x800080, fill 0x5e005e00⟩], [
  ⟨0, 1, fill 0x180c422c⟩,
  ⟨0, 2, fill 0x14524e58⟩,
  ⟨0, 3, fill 0xc740c5e⟩,
  ⟨1, 2, fill 0x6594478⟩,
  ⟨1, 3, fill 0xc74445d⟩,
  ⟨2, 3, fill 0x4803⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5405
