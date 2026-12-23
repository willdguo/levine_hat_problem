import Levine.ChartWalshData.SignedPivot6_173Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot6_173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 10 2 0

def blocks := masks 10 2 [
  0x3c603c600a70267,
  0x31903190319017a]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x2d202d202d20152, fill 0x2302230223024602⟩,
  ⟨fill 0x3f103f1007102e4, fill 0x3001300155013d08⟩,
  ⟨fill 0x3640364036403a0, fill 0x1c081c081c086510⟩,
  ⟨fill 0x300030003a00188, fill 0x6420642065105e80⟩,
  ⟨fill 0x188018802080000, fill 0x5e805e803b800000⟩], [
  ⟨0, 1, fill 0x326c326c22304574⟩,
  ⟨0, 2, fill 0x1461146100000724⟩,
  ⟨0, 3, fill 0x260d260d00000000⟩,
  ⟨1, 2, fill 0xd264c80⟩,
  ⟨1, 3, fill 0x3406340634060000⟩,
  ⟨1, 4, fill 0x66a066a0a0a0000⟩,
  ⟨2, 3, fill 0x1801180115270a0a⟩,
  ⟨3, 4, fill 0xa0a0a0a00000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_173
