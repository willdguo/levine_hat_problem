import Levine.ChartWalshData.SignedPivot4_5781Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_5781

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 3 0

def blocks := masks 8 3 [
  0xf800f800f800d400b20012009100a1,
  0xb2]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x6100610061002100d4006100b20044, fill 0x50415041504154112c08504137027c28⟩,
  ⟨fill 0x5200520052005200e80044008100e8, fill 0x62026202620262022a807c2805412a80⟩,
  ⟨fill 0x340034003400e8005200e800200052, fill 0x7908790879082a8062022a8001446202⟩,
  ⟨fill 0xe800e800e800d40090005200400000, fill 0x2a802a802a802c085020620204500000⟩,
  ⟨fill 0xe0000000000000, fill 0x5500000000000000⟩], [
  ⟨0, 1, fill 0x27110000051c6303⟩,
  ⟨0, 2, fill 0x442a2a80500205492a80⟩,
  ⟨0, 3, fill 0x50025002500200000000000005490000⟩,
  ⟨1, 2, fill 0x2a802a802a8069256920330501d26909⟩,
  ⟨1, 3, fill 0x683d683d683d2a8050022a8004ce0000⟩,
  ⟨1, 4, fill 0x1439000000000000⟩,
  ⟨2, 3, fill 0x32353235323527050000690d05490000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5781
