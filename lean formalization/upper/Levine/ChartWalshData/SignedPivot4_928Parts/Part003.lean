import Levine.ChartWalshData.SignedPivot4_928Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_928

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 1 0

def blocks := masks 8 1 [
  0xc800c3]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x3100b1, fill 0x55016d01⟩,
  ⟨fill 0xf20024, fill 0x5d227828⟩,
  ⟨fill 0x240008, fill 0x78287f80⟩,
  ⟨fill 0xc000c0, fill 0x3b103b10⟩], [
  ⟨0, 1, fill 0x19f819d2⟩,
  ⟨0, 2, fill 0x11a21208⟩,
  ⟨0, 3, fill 0xd0a4a82⟩,
  ⟨1, 2, fill 0x18010000⟩,
  ⟨1, 3, fill 0xd204981⟩,
  ⟨2, 3, fill 0x9a30000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_928
