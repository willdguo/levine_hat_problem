import Levine.ChartWalshData.SignedPivot3_1231Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot3_1231

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 7 2 0

def blocks := masks 7 2 [
  0x24002400420062,
  0x7c]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x11001100110019, fill 0x5501550155012a81⟩,
  ⟨fill 0x52005200340074, fill 0x6202620279087d38⟩,
  ⟨fill 0x8000800080052, fill 0x7f807f807f806202⟩,
  ⟨fill 0x34003400520000, fill 0x7908790862020000⟩], [
  ⟨0, 1, fill 0x438043804c826242⟩,
  ⟨0, 2, fill 0xa0a0a0a0a0a6848⟩,
  ⟨0, 3, fill 0x4c964c9643940000⟩,
  ⟨1, 2, fill 0x6032a41⟩,
  ⟨1, 3, fill 0x4380438043940000⟩,
  ⟨2, 3, fill 0x617061700000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1231
