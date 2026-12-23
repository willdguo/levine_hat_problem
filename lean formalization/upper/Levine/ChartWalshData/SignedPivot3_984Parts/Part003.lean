import Levine.ChartWalshData.SignedPivot3_984Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot3_984

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 7 2 0

def blocks := masks 7 2 [
  0x9000900460071,
  0x12]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x52005200520004, fill 0x7432743274327878⟩,
  ⟨fill 0x44004400080068, fill 0x6a386a387f806880⟩,
  ⟨fill 0x59005900440021, fill 0x388138816a385015⟩,
  ⟨fill 0x52, fill 0x7432⟩,
  ⟨fill 0x60, fill 0x1700⟩], [
  ⟨0, 1, fill 0x39413941221c6001⟩,
  ⟨0, 2, fill 0x281c281c26c05922⟩,
  ⟨0, 3, fill 0x2d00⟩,
  ⟨0, 4, fill 0x1412⟩,
  ⟨1, 2, fill 0x3156315624564818⟩,
  ⟨1, 3, fill 0x2819⟩,
  ⟨2, 3, fill 0x528⟩,
  ⟨2, 4, fill 0x1412⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_984
