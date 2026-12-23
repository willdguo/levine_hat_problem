import Levine.ChartWalshData.SignedPivot4_985Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_985

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 2 0

def blocks := masks 8 2 [
  0x2c002c002400b4,
  0xb80028]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x39003900910039, fill 0x2a812a8150412a81⟩,
  ⟨fill 0x7a007a00d200d0, fill 0x1a821a8260420624⟩,
  ⟨fill 0xe400e40018002c, fill 0x7e087e087f8407a8⟩,
  ⟨fill 0x40, fill 0x330⟩], [
  ⟨0, 1, fill 0x32683268703c02a8⟩,
  ⟨0, 2, fill 0x12e212e260420000⟩,
  ⟨0, 3, fill 0x2a8⟩,
  ⟨1, 2, fill 0x22e122e1504101d3⟩,
  ⟨1, 3, fill 0x74b⟩,
  ⟨2, 3, fill 0x4c7⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_985
