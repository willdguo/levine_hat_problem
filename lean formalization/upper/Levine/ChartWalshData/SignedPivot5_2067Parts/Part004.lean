import Levine.ChartWalshData.SignedPivot5_2067Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_2067

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 1 0

def blocks := masks 9 1 [
  0x1a10021,
  0xde01f2]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x3900c4, fill 0x2a817f48⟩,
  ⟨fill 0x1680031, fill 0x1ec05501⟩,
  ⟨fill 0x1c00140, fill 0x67006110⟩,
  ⟨fill 0x180, fill 0x6620⟩], [
  ⟨0, 1, fill 0x27202720⟩,
  ⟨0, 2, fill 0x6ec2720⟩,
  ⟨0, 3, fill 0x2411⟩,
  ⟨1, 2, fill 0x22af258c⟩,
  ⟨1, 3, fill 0x79c⟩,
  ⟨2, 3, fill 0x238d⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2067
