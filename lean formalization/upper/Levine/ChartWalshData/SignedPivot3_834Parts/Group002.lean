import Levine.ChartWalshData.SignedPivot3_834Parts.Group001


namespace Levine.ChartWalshPrice.SignedPivot3_834

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 7 1 0

def blocks := masks 7 1 [
  0x4a0041]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x4c0032, fill 0xe986552⟩,
  ⟨fill 0x520024, fill 0x6f127b58⟩,
  ⟨fill 0x680008, fill 0x75c07f80⟩], [
  ⟨0, 1, fill 0x5e10781⟩,
  ⟨0, 2, fill 0x536031c⟩,
  ⟨1, 2, fill 0x49d0536⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_834
