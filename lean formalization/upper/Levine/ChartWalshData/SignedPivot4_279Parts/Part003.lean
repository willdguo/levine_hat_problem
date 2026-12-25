import Levine.ChartWalshData.SignedPivot4_279Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 2 0

def blocks := masks 8 2 [
  0xd8005600650053]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x710071009200b1, fill 0x5601560122221101⟩,
  ⟨fill 0x920092000800a4, fill 0x222222227f803c28⟩,
  ⟨fill 0x6c000800a40008, fill 0x4a87f803c287f80⟩,
  ⟨fill 0xd800d000000092, fill 0x3884470400002222⟩,
  ⟨fill 0x48000000000000, fill 0x7cc0000000000000⟩], [
  ⟨0, 1, fill 0x26c024780000⟩,
  ⟨0, 2, fill 0x15c0210626c00000⟩,
  ⟨0, 3, fill 0x138a0000110c⟩,
  ⟨0, 4, fill 0x686000000000000⟩,
  ⟨1, 2, fill 0x54922322226⟩,
  ⟨1, 3, fill 0x238900003285⟩,
  ⟨1, 4, fill 0x329000000000000⟩,
  ⟨2, 3, fill 0x1801300300002125⟩,
  ⟨2, 4, fill 0xd27000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_279
