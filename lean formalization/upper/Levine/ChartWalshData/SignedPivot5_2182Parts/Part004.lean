import Levine.ChartWalshData.SignedPivot5_2182Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_2182

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 3 0

def blocks := masks 9 3 [
  0x5f005f005f00a7005700e600a500d2]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x310031003100310031007100310071, fill 0x55015501550155015501542155015421⟩,
  ⟨fill 0x64006400640064006401c800640024, fill 0x790879087908790879080c8079087828⟩,
  ⟨fill 0x1000100010001000100002401000100, fill 0x66006600660066006600782866006600⟩,
  ⟨fill 0x10000000000, fill 0x660000000000⟩], [
  ⟨0, 1, fill 0x66a666a666a6661266260f2266106784⟩,
  ⟨0, 2, fill 0x610c610c610c61b8618c2a8061ba602e⟩,
  ⟨0, 3, fill 0x25a200000000⟩,
  ⟨1, 2, fill 0x45a345a345a345a345a3223145a345a3⟩,
  ⟨1, 3, fill 0x2d1300000000⟩,
  ⟨2, 3, fill 0x8b100000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2182
