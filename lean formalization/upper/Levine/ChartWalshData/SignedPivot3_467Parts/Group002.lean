import Levine.ChartWalshData.SignedPivot3_467Parts.Group001


namespace Levine.ChartWalshPrice.SignedPivot3_467

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 7 2 0

def blocks := masks 7 2 [
  0x4c004c000a0047]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x7a007a00310072, fill 0xe920e9254017112⟩,
  ⟨fill 0x64006400640008, fill 0x6f186f186f187f80⟩,
  ⟨fill 0x48004800400064, fill 0x69a069a016206f18⟩], [
  ⟨0, 1, fill 0x9e009e01620035d⟩,
  ⟨0, 2, fill 0x95c095c460813c1⟩,
  ⟨1, 2, fill 0x896089654031156⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_467
