import Levine.ChartWalshData.SignedPivot4_5658Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_5658

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 2 0

def blocks := masks 8 2 [
  0x3f00f800270032]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x51005100610071, fill 0x5c015c015f115f05⟩,
  ⟨fill 0xbc00bc00b400b4, fill 0x758875880a080a08⟩,
  ⟨fill 0xc000c000400030, fill 0x7820782009400310⟩,
  ⟨fill 0xc00040, fill 0x78200940⟩], [
  ⟨0, 1, fill 0x3866382611620a70⟩,
  ⟨0, 2, fill 0x340c344c122a0348⟩,
  ⟨0, 3, fill 0x3480938⟩,
  ⟨1, 2, fill 0x1c451c050ba10ba1⟩,
  ⟨1, 3, fill 0x1ac30ba1⟩,
  ⟨2, 3, fill 0x198b0ba1⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5658
