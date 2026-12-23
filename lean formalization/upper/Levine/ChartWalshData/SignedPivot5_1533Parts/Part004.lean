import Levine.ChartWalshData.SignedPivot5_1533Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_1533

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0x82,
  0x125]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x31, fill 0x5501⟩,
  ⟨fill 0x8, fill 0x7f80⟩,
  ⟨fill 0x144, fill 0x548⟩,
  ⟨fill 0x92, fill 0x6442⟩], [
  ⟨0, 2, fill 0x1460⟩,
  ⟨0, 3, fill 0x578⟩,
  ⟨1, 2, fill 0x3003⟩,
  ⟨2, 3, fill 0x25b0⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1533
