import Levine.ChartWalshData.SignedPivot4_1115Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_1115

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 2 0

def blocks := masks 8 2 [
  0x6c0082]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xb100b100390031, fill 0x2c012c012a815501⟩,
  ⟨fill 0xf200f200f20024, fill 0x1a221a221a227828⟩,
  ⟨fill 0x24002400240008, fill 0x7828782878287f80⟩,
  ⟨fill 0x880088000000f2, fill 0x680068000001a22⟩], [
  ⟨0, 1, fill 0x2828282828281170⟩,
  ⟨0, 2, fill 0xda00da00b620000⟩,
  ⟨0, 3, fill 0x5028⟩,
  ⟨1, 2, fill 0x2a802a802a110353⟩,
  ⟨1, 3, fill 0x5280⟩,
  ⟨2, 3, fill 0x653065300000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1115
