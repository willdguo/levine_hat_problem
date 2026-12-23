import Levine.ChartWalshData.SignedPivot5_1650Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_1650

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 2 0

def blocks := masks 9 2 [
  0xc500c500b200a1,
  0x7500d4]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x1d201d200910108, fill 0x942094251611580⟩,
  ⟨fill 0x510051010800b0, fill 0x5441544115800464⟩,
  ⟨fill 0x84008400d00091, fill 0x7c487c4805245161⟩,
  ⟨fill 0x1000100000000e0, fill 0x6a006a0000000570⟩], [
  ⟨0, 1, fill 0xef80ef805340530⟩,
  ⟨0, 2, fill 0x2cf02cf015800530⟩,
  ⟨0, 3, fill 0x285928590000050d⟩,
  ⟨1, 2, fill 0x4252425211290530⟩,
  ⟨1, 3, fill 0x48584858000004a9⟩,
  ⟨2, 3, fill 0x48034803000001a4⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1650
