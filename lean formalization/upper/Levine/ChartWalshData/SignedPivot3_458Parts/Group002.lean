import Levine.ChartWalshData.SignedPivot3_458Parts.Group001


namespace Levine.ChartWalshPrice.SignedPivot3_458

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 7 2 0

def blocks := masks 7 2 [
  0x4e004800460071,
  0x74]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x31003100310052, fill 0x5401540154016832⟩,
  ⟨fill 0x52003200520075, fill 0x6832673268322239⟩,
  ⟨fill 0x44002400080050, fill 0x763879387f800e54⟩,
  ⟨fill 0x68000000440000, fill 0x7080000076380000⟩], [
  ⟨0, 1, fill 0x7088501c00000a14⟩,
  ⟨0, 2, fill 0x449644020331⟩,
  ⟨0, 3, fill 0x6408000044020000⟩,
  ⟨1, 2, fill 0x5401421d0932⟩,
  ⟨1, 3, fill 0x501c00004a810000⟩,
  ⟨2, 3, fill 0x41700000c150000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_458
