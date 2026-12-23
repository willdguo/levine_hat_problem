import Levine.ChartWalshData.SignedPivot5_4309Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_4309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 2 0

def blocks := masks 9 2 [
  0x1c701c7007101d3,
  0x115]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x1f101f1018200c8, fill 0x6a016a015c226b80⟩,
  ⟨fill 0x42004201080042, fill 0x6222622255806222⟩,
  ⟨fill 0x94009400600094, fill 0x6828682805046828⟩,
  ⟨fill 0xb00000, fill 0x11100000⟩], [
  ⟨0, 1, fill 0x2828282814142828⟩,
  ⟨0, 2, fill 0x2222222215c02222⟩,
  ⟨0, 3, fill 0x15c00000⟩,
  ⟨1, 2, fill 0x2a952a95051a2a84⟩,
  ⟨1, 3, fill 0x110e0000⟩,
  ⟨2, 3, fill 0x15c00000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_4309
