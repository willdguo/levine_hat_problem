import Levine.ChartWalshData.SignedPivot4_704Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_704

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 2 0

def blocks := masks 8 2 [
  0x6e007d00c800a5]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xf1005200f10052, fill 0x3e0167423e016742⟩,
  ⟨fill 0x5200f1005a0031, fill 0x67423e0118c25501⟩,
  ⟨fill 0xe000d000480008, fill 0x6b506b047ea07f80⟩,
  ⟨fill 0xc00064, fill 0x6b007908⟩], [
  ⟨0, 1, fill 0xa580b1c0aa013a0⟩,
  ⟨0, 2, fill 0x6ea0e89418a1811⟩,
  ⟨0, 3, fill 0x58200da0⟩,
  ⟨1, 2, fill 0xe8907aa00000a0a⟩,
  ⟨1, 3, fill 0x1a290da0⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_704
