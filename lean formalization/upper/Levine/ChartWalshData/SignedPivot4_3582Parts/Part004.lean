import Levine.ChartWalshData.SignedPivot4_3582Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_3582

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 3 0

def blocks := masks 8 3 [
  0xaf00af00ae004e008900a800c60041,
  0x68]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x71007100b100b1002200b100d1002a, fill 0x54015401350135016602350134411982⟩,
  ⟨fill 0x220022002200e2003400e20082003c, fill 0x66026602660207027808070206420788⟩,
  ⟨fill 0x340034003400f400b100f400c80071, fill 0x7808780878081908350119081e805401⟩,
  ⟨fill 0xc8000000c8000000a8, fill 0x1e8000001e8000001fc0⟩], [
  ⟨0, 1, fill 0x708870887088130034011314168814c0⟩,
  ⟨0, 2, fill 0x6482648264820d0070880d14065e14c0⟩,
  ⟨0, 3, fill 0xa0a00000a0a00001089⟩,
  ⟨1, 2, fill 0x544154413441150164821515145514c0⟩,
  ⟨1, 3, fill 0x483⟩,
  ⟨2, 3, fill 0x140a⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3582
