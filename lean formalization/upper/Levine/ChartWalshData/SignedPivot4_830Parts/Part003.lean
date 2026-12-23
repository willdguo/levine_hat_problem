import Levine.ChartWalshData.SignedPivot4_830Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_830

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 1 0

def blocks := masks 8 1 [
  0xe7]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x310031, fill 0x55015501⟩,
  ⟨fill 0x720092, fill 0x67023a42⟩,
  ⟨fill 0x80008, fill 0x7f807f80⟩,
  ⟨fill 0x800044, fill 0x5c207948⟩], [
  ⟨0, 1, fill 0x16880000⟩,
  ⟨0, 2, fill 0xa721122⟩,
  ⟨0, 3, fill 0xdd81122⟩,
  ⟨1, 2, fill 0x18011148⟩,
  ⟨1, 3, fill 0xdd813a0⟩,
  ⟨2, 3, fill 0x351⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_830
