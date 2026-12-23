import Levine.ChartWalshData.SignedPivot6_388Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot6_388

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 10 1 0

def blocks := masks 10 1 [
  0x3d600e6,
  0x3680088]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x710071, fill 0x54015401⟩,
  ⟨fill 0x2240224, fill 0x1c081c08⟩,
  ⟨fill 0xc800c8, fill 0x7c807c80⟩,
  ⟨fill 0x3000300, fill 0x70207020⟩], [
  ⟨0, 1, fill 0x599258d2⟩,
  ⟨0, 2, fill 0x28282828⟩,
  ⟨0, 3, fill 0x34803480⟩,
  ⟨1, 2, fill 0x60016001⟩,
  ⟨1, 3, fill 0x34803480⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_388
