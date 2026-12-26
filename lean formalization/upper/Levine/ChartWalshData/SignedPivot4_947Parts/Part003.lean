import Levine.ChartWalshData.SignedPivot4_947Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_947

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 1 0

def blocks := masks 8 1 [
  0x2200a1]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xc400f2, fill 0x6e487002⟩,
  ⟨fill 0x800e4, fill 0x7f806e18⟩,
  ⟨fill 0xf20008, fill 0x70027f80⟩,
  ⟨fill 0x800031, fill 0x15105501⟩], [
  ⟨0, 1, fill 0x353052e0⟩,
  ⟨0, 2, fill 0x32b00349⟩,
  ⟨0, 3, fill 0x25a261e0⟩,
  ⟨1, 2, fill 0x33001122⟩,
  ⟨1, 3, fill 0x140a61e0⟩,
  ⟨2, 3, fill 0x31a80000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_947
