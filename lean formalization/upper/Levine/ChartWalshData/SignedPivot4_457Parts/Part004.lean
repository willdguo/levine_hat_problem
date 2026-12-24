import Levine.ChartWalshData.SignedPivot4_457Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_457

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 2 0

def blocks := masks 8 2 [
  0xa200e1]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x51005100510072, fill 0x5401540154016702⟩,
  ⟨fill 0x72007200080008, fill 0x670267027f807f80⟩,
  ⟨fill 0x8000800720051, fill 0x7f807f8067025401⟩,
  ⟨fill 0xc000c000e000c0, fill 0x1910191019201910⟩], [
  ⟨0, 1, fill 0x15c015c014221d30⟩,
  ⟨0, 2, fill 0x14721472159015a0⟩,
  ⟨0, 3, fill 0x15c015c015900da1⟩,
  ⟨1, 2, fill 0x1d301d301d301412⟩,
  ⟨1, 3, fill 0xdc10dc117121123⟩,
  ⟨2, 3, fill 0x114311430b9015a0⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_457
