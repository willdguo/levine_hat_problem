import Levine.ChartWalshData.SignedPivot4_1188Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_1188

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 1 0

def blocks := masks 8 1 [
  0x24]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x3100d1, fill 0x55014941⟩,
  ⟨fill 0xb20052, fill 0x7c226062⟩,
  ⟨fill 0x480048, fill 0x79807980⟩], [
  ⟨0, 1, fill 0x19806180⟩,
  ⟨0, 2, fill 0x1e526042⟩,
  ⟨1, 2, fill 0x17094149⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1188
