import Levine.ChartWalshData.SignedPivot6_438Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot6_438

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 10 0 0

def blocks := masks 10 0 [
  0x2b7,
  0x1b9]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x292, fill 0x3622⟩,
  ⟨fill 0x2a4, fill 0x2828⟩,
  ⟨fill 0x2c8, fill 0x2e80⟩], [
  ⟨0, 1, fill 0x2bc0⟩,
  ⟨0, 2, fill 0x2968⟩,
  ⟨1, 2, fill 0x2362⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_438
