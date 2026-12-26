import Levine.ChartWalshData.SignedPivot4_943Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_943

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 3 0

def blocks := masks 8 3 [
  0xcf004e002c0022]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x310031003100310039003100390091, fill 0x55015501550155012a8155012a814441⟩,
  ⟨fill 0xf200f200f200f200fa00f200fa00c4, fill 0x74027402740274020b8274020b826a48⟩,
  ⟨fill 0x640064006400640064006400640008, fill 0x7b087b087b087b087b087b087b087f80⟩], [
  ⟨0, 1, fill 0x31a831a831a831a823283108231846a0⟩,
  ⟨0, 2, fill 0x34d234d234d234d203a234720392426a⟩,
  ⟨1, 2, fill 0x15a115a115a115a122d1150122e14441⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_943
