import Levine.ChartWalshData.SignedPivot3_1248Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot3_1248

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 7 1 0

def blocks := masks 7 1 [
  0x5a0054]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x190022, fill 0x2a816742⟩,
  ⟨fill 0x3c0008, fill 0x6887f80⟩,
  ⟨fill 0x2a0050, fill 0x18c21450⟩,
  ⟨fill 0x500000, fill 0x14500000⟩], [
  ⟨0, 1, fill 0xc901458⟩,
  ⟨0, 2, fill 0x2d01584⟩,
  ⟨0, 3, fill 0x44a0000⟩,
  ⟨1, 2, fill 0xaa5054e⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1248
