import Levine.ChartWalshData.SignedPivot4_592Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_592

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 2 0

def blocks := masks 8 2 [
  0x2b004200210082,
  0xf4]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x31003100920031, fill 0x5501550142425501⟩,
  ⟨fill 0xac00a400c40008, fill 0x23885c085d487f80⟩,
  ⟨fill 0xf2000800080024, fill 0x43027f807f807828⟩,
  ⟨fill 0x6800f2000000f2, fill 0x7ec0430200004302⟩], [
  ⟨0, 1, fill 0x4422498043900a0a⟩,
  ⟨0, 2, fill 0xa0a415849c4⟩,
  ⟨0, 3, fill 0x46a000004688⟩,
  ⟨1, 2, fill 0x42c1000042430000⟩,
  ⟨1, 3, fill 0x73045a100000c09⟩,
  ⟨2, 3, fill 0x3990000000049c4⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_592
