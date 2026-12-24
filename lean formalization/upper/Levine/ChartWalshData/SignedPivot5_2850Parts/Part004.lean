import Levine.ChartWalshData.SignedPivot5_2850Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_2850

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 1 0

def blocks := masks 9 1 [
  0x730073,
  0x5c0194]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x1990171, fill 0x2cc15061⟩,
  ⟨fill 0x340188, fill 0x78487980⟩,
  ⟨fill 0xe801a2, fill 0x7ca06042⟩], [
  ⟨0, 1, fill 0x18a0604e⟩,
  ⟨0, 2, fill 0x184e7088⟩,
  ⟨1, 2, fill 0x8c7504d⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2850
