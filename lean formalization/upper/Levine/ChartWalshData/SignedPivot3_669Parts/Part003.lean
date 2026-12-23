import Levine.ChartWalshData.SignedPivot3_669Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot3_669

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 7 2 0

def blocks := masks 7 2 [
  0x2f002e003c0062]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x59001100590011, fill 0x3cc155413cc15541⟩,
  ⟨fill 0x72007200720064, fill 0x7112711271126f18⟩,
  ⟨fill 0x68002400580060, fill 0x68e0791869941760⟩,
  ⟨fill 0x6800000000, fill 0x68e000000000⟩], [
  ⟨0, 1, fill 0x6060405420940360⟩,
  ⟨0, 2, fill 0x720a0836323a438a⟩,
  ⟨0, 3, fill 0x490800000000⟩,
  ⟨1, 2, fill 0x3241000032814141⟩,
  ⟨1, 3, fill 0x414100000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_669
