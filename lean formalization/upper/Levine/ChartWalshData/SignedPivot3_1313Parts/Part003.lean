import Levine.ChartWalshData.SignedPivot3_1313Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot3_1313

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 7 3 0

def blocks := masks 7 3 [
  0x3e003e003e003e000d001a00180064,
  0x7a]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x190019001900190022001900190019, fill 0x2a812a812a812a8167422a812a812a81⟩,
  ⟨fill 0x220022002200220019003c0022006a, fill 0x67426742674267422a810688674248e2⟩,
  ⟨fill 0x3c003c003c003c003c002a003c0060, fill 0x688068806880688068818c206885104⟩,
  ⟨fill 0x7800000034, fill 0x2ed000007908⟩], [
  ⟨0, 1, fill 0x68c068c068c068c06880c900698680c⟩,
  ⟨0, 2, fill 0x2606260626062606228102d026124102⟩,
  ⟨0, 3, fill 0x44a00000984⟩,
  ⟨1, 2, fill 0x228522852285228526020a9122910000⟩,
  ⟨1, 3, fill 0x2891⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1313
