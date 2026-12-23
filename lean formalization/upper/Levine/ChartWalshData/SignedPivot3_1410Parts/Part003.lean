import Levine.ChartWalshData.SignedPivot3_1410Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot3_1410

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 7 1 0

def blocks := masks 7 1 [
  0x1f0054]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x110008, fill 0x55017f80⟩,
  ⟨fill 0x6c0050, fill 0x1c80544⟩,
  ⟨fill 0x580064, fill 0x7ac47e48⟩,
  ⟨fill 0x200000, fill 0x3200000⟩], [
  ⟨0, 1, fill 0x11700668⟩,
  ⟨0, 2, fill 0x2680564⟩,
  ⟨0, 3, fill 0x13180000⟩,
  ⟨1, 2, fill 0x12210780⟩,
  ⟨1, 3, fill 0x3510000⟩,
  ⟨2, 3, fill 0x10490000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1410
