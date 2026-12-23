import Levine.ChartWalshData.SignedPivot4_661Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_661

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 2 0

def blocks := masks 8 2 [
  0x670062]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x31003100520091, fill 0x5501550167427141⟩,
  ⟨fill 0xf200f200080064, fill 0x430243027f807908⟩,
  ⟨fill 0x64006400c40008, fill 0x790879085d487f80⟩,
  ⟨fill 0x8000800000052, fill 0x7f807f8000006742⟩], [
  ⟨0, 1, fill 0x13a013a009490940⟩,
  ⟨0, 2, fill 0xdf20df20ba10a0a⟩,
  ⟨0, 3, fill 0xa0a0a0a000013a0⟩,
  ⟨1, 2, fill 0x13a013a003430000⟩,
  ⟨1, 3, fill 0x1141⟩,
  ⟨2, 3, fill 0x653065300000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_661
