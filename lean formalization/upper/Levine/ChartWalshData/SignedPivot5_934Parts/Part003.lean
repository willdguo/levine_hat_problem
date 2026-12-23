import Levine.ChartWalshData.SignedPivot5_934Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_934

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 3 0

def blocks := masks 9 3 [
  0xda00da00da00da0066005601d400e6,
  0x59]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x710071007100710071007101120052, fill 0x5401540154015401540154012e226722⟩,
  ⟨fill 0x12401240124012400d20192014801b1, fill 0x30283028302830287122382236800b01⟩,
  ⟨fill 0x11201120112011200880088012401d0, fill 0x2e222e222e222e226980698030285f04⟩,
  ⟨fill 0x14801480148014801240064000000a0, fill 0x36803680368036803028792800001610⟩], [
  ⟨0, 1, fill 0x142014201420142053605a08306d0e44⟩,
  ⟨0, 2, fill 0x1420142014201420534a5a0832811859⟩,
  ⟨0, 3, fill 0x140a140a140a140a52f252c60000130c⟩,
  ⟨1, 2, fill 0x348034803480348072785a0822660000⟩,
  ⟨1, 3, fill 0x310731073107310773c01ac500000706⟩,
  ⟨2, 3, fill 0x250d250d250d250d2132480300000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_934
