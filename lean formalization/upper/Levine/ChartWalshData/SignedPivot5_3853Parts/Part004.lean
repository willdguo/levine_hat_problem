import Levine.ChartWalshData.SignedPivot5_3853Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_3853

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 2 0

def blocks := masks 9 2 [
  0x1c001c00330193,
  0xd40035]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xf900f9002201c8, fill 0x3481348166222880⟩,
  ⟨fill 0x620062003400c2, fill 0x6022602278287862⟩,
  ⟨fill 0x34003401c000b0, fill 0x7828782857001854⟩,
  ⟨fill 0x180018000000094, fill 0x5100510000006068⟩], [
  ⟨0, 1, fill 0x704c704c53102869⟩,
  ⟨0, 2, fill 0x31463146502c2843⟩,
  ⟨0, 3, fill 0x704c704c00002826⟩,
  ⟨1, 2, fill 0x6111611142362869⟩,
  ⟨1, 3, fill 0x704c704c000020c5⟩,
  ⟨2, 3, fill 0x50575057000008e3⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3853
