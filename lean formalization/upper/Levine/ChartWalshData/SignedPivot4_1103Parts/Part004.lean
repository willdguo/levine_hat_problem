import Levine.ChartWalshData.SignedPivot4_1103Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_1103

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 2 0

def blocks := masks 8 2 [
  0xa900340012]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x3100f200310021, fill 0x55015b2255015505⟩,
  ⟨fill 0x720031007200a4, fill 0x6322550163224028⟩,
  ⟨fill 0x8800e000880088, fill 0x47803d4047804780⟩,
  ⟨fill 0x80000000800072, fill 0x3800000038006322⟩,
  ⟨fill 0x80, fill 0x3800⟩], [
  ⟨0, 1, fill 0x7800d4007804172⟩,
  ⟨0, 2, fill 0x1b5045891b145a08⟩,
  ⟨0, 3, fill 0x2a8⟩,
  ⟨1, 2, fill 0x2d00491a2d004172⟩,
  ⟨2, 3, fill 0x3003000030032828⟩,
  ⟨2, 4, fill 0x3003⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1103
