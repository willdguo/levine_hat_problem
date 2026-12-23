import Levine.ChartWalshData.SignedPivot5_672Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_672

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 1 0

def blocks := masks 9 1 [
  0x1d501d4]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x1120071, fill 0x56025401⟩,
  ⟨fill 0x80112, fill 0x7f805602⟩,
  ⟨fill 0xc00008, fill 0x7407f80⟩,
  ⟨fill 0x14000c0, fill 0x31200740⟩,
  ⟨fill 0x140, fill 0x3120⟩], [
  ⟨0, 1, fill 0x12640000⟩,
  ⟨0, 2, fill 0x13841464⟩,
  ⟨0, 3, fill 0x13841584⟩,
  ⟨0, 4, fill 0x1584⟩,
  ⟨1, 2, fill 0x3270601⟩,
  ⟨1, 3, fill 0x11430601⟩,
  ⟨1, 4, fill 0x601⟩,
  ⟨2, 3, fill 0x13840326⟩,
  ⟨2, 4, fill 0x1143⟩,
  ⟨3, 4, fill 0x1385⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_672
