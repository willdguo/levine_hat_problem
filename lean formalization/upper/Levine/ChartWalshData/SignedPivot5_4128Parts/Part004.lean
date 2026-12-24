import Levine.ChartWalshData.SignedPivot5_4128Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_4128

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 3 0

def blocks := masks 9 3 [
  0x12e012e012e0127012300d301220073,
  0x99]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x110011001101510151001100110011, fill 0x55415541554131413141554155415541⟩,
  ⟨fill 0xf400f400f400880088006200880088, fill 0x74087408740875807580600275807580⟩,
  ⟨fill 0x1600160016001600160019001600160, fill 0x64606460646064606460681064606460⟩,
  ⟨fill 0xc000000000, fill 0xc0400000000⟩,
  ⟨fill 0x1c000000000, fill 0x6e0000000000⟩], [
  ⟨0, 1, fill 0x24762476247624762476000024762476⟩,
  ⟨0, 2, fill 0x349e349e349e259625964e0225962596⟩,
  ⟨0, 3, fill 0x4e0200000000⟩,
  ⟨0, 4, fill 0x441600000000⟩,
  ⟨1, 2, fill 0x14d514d514d5214b2143600105550553⟩,
  ⟨1, 3, fill 0x600100000000⟩,
  ⟨1, 4, fill 0x600100000000⟩,
  ⟨2, 3, fill 0x2e0300000000⟩,
  ⟨2, 4, fill 0x280600000000⟩,
  ⟨3, 4, fill 0xc1100000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_4128
