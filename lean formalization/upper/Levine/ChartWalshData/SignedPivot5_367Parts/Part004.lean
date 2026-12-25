import Levine.ChartWalshData.SignedPivot5_367Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_367

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 2 0

def blocks := masks 9 2 [
  0x1ec01ec007c01a7]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xf900f900f90031, fill 0x2981298129815541⟩,
  ⟨fill 0x5a005a01ec0092, fill 0x1982198241886542⟩,
  ⟨fill 0x88008801000188, fill 0x7ca07ca045203980⟩,
  ⟨fill 0xc80000, fill 0x7cc00000⟩], [
  ⟨0, 1, fill 0x30b830b84ae03190⟩,
  ⟨0, 2, fill 0x11d211d24408216a⟩,
  ⟨0, 3, fill 0x7800000⟩,
  ⟨1, 2, fill 0x21d121d100001169⟩,
  ⟨1, 3, fill 0x9b50000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_367
