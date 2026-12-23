import Levine.ChartWalshData.SignedPivot5_490Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_490

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 1 0

def blocks := masks 9 1 [
  0x15100b1]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x5201d2, fill 0x66023802⟩,
  ⟨fill 0x8801e4, fill 0x78802608⟩,
  ⟨fill 0xb100b1, fill 0x52415241⟩,
  ⟨fill 0x100, fill 0x5900⟩], [
  ⟨0, 1, fill 0x532d0000⟩,
  ⟨0, 2, fill 0x70885914⟩,
  ⟨0, 3, fill 0x7088⟩,
  ⟨1, 2, fill 0x63020000⟩,
  ⟨1, 3, fill 0x2217⟩,
  ⟨2, 3, fill 0x1a9c⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_490
