import Levine.ChartWalshData.SignedPivot4_5280Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 3 0

def blocks := masks 8 3 [
  0x6b006b00aa00260022004100f20022,
  0x680014]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x3c003c00b1002200d4002200590008, fill 0x6a806a8340167220c2867223e817f80⟩,
  ⟨fill 0xc200c2003c000800080034003c0022, fill 0x1222122206a87f807f80792806a86722⟩,
  ⟨fill 0xa800a800c2003400220008002a00d4, fill 0x1ec01ec01222792867227f8018a20c28⟩,
  ⟨fill 0x6800000000000000000000, fill 0x6a8400000000000000000000⟩], [
  ⟨0, 1, fill 0x13c113c13056092905630bc108a20c68⟩,
  ⟨0, 2, fill 0x1323132300000b810dc1096902a80563⟩,
  ⟨1, 2, fill 0x2a802a813c103230c6803630ac10dc1⟩,
  ⟨1, 3, fill 0x232100000000000000000000⟩,
  ⟨2, 3, fill 0x2a800000000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280
