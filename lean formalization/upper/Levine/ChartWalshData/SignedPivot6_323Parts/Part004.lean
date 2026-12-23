import Levine.ChartWalshData.SignedPivot6_323Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot6_323

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 10 2 0

def blocks := masks 10 2 [
  0x113011301130113,
  0x184018400d402d5]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x271027102710271, fill 0x2d012d012d012d01⟩,
  ⟨fill 0x8000800080008, fill 0x7f807f807f807f80⟩,
  ⟨fill 0x52005200520052, fill 0x6602660266026602⟩,
  ⟨fill 0x200020000640064, fill 0x7820782078087808⟩], [
  ⟨0, 1, fill 0x12661266122e124e⟩,
  ⟨0, 2, fill 0x2a8c2a8c2ac42aa4⟩,
  ⟨0, 3, fill 0x318a318a31c231a2⟩,
  ⟨1, 3, fill 0x307030703070307⟩,
  ⟨2, 3, fill 0x2a8c2a8c2ac42aa4⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_323
