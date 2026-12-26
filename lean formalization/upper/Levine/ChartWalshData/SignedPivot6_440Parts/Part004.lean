import Levine.ChartWalshData.SignedPivot6_440Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot6_440

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 10 1 0

def blocks := masks 10 1 [
  0x39101e1,
  0x360036,
  0x2380048]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x3d20192, fill 0x17025602⟩,
  ⟨fill 0x3640124, fill 0x1d085c08⟩,
  ⟨fill 0x1c00380, fill 0x31207020⟩,
  ⟨fill 0x2c802c8, fill 0x2a802a80⟩], [
  ⟨0, 1, fill 0xb601a25⟩,
  ⟨0, 2, fill 0x25c53480⟩,
  ⟨0, 3, fill 0x28282828⟩,
  ⟨1, 2, fill 0x25c53480⟩,
  ⟨1, 3, fill 0x22222222⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_440
