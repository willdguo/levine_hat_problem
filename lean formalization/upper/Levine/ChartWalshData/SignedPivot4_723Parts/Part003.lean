import Levine.ChartWalshData.SignedPivot4_723Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_723

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 0 0

def blocks := masks 8 0 [
  0x67]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x31, fill 0x5501⟩,
  ⟨fill 0xd2, fill 0x6942⟩,
  ⟨fill 0x8, fill 0x7f80⟩,
  ⟨fill 0x80, fill 0xe10⟩], [
  ⟨0, 1, fill 0xda0⟩,
  ⟨0, 2, fill 0xf30⟩,
  ⟨0, 3, fill 0x7aa⟩,
  ⟨1, 2, fill 0xf30⟩,
  ⟨1, 3, fill 0xba1⟩,
  ⟨2, 3, fill 0xc0b⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_723
