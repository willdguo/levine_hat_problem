import Levine.ChartWalshData.SignedPivot4_989Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_989

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 2 0

def blocks := masks 8 2 [
  0xaf00af009f00b2,
  0x1d]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x31003100310031, fill 0x5501550155015501⟩,
  ⟨fill 0x7200720072004c, fill 0x65026502650204c8⟩,
  ⟨fill 0x840084008400ba, fill 0x7148714871481082⟩,
  ⟨fill 0xd8, fill 0x7584⟩], [
  ⟨0, 1, fill 0x31a831a831a81484⟩,
  ⟨0, 2, fill 0x25a225a225a21484⟩,
  ⟨0, 3, fill 0x140a⟩,
  ⟨1, 2, fill 0x15a115a115a11484⟩,
  ⟨1, 3, fill 0x483⟩,
  ⟨2, 3, fill 0x1089⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_989
