import Levine.ChartWalshData.SignedPivot5_1541Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_1541

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 1541 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1541


namespace Levine.ChartWalshPrice.SignedPivot5_1541

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 1541 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1541


namespace Levine.ChartWalshPrice.SignedPivot5_1541

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 2 0

def blocks := masks 9 2 [
  0x1aa01aa01490173,
  0x34]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x39003900b200f1, fill 0x2a812a8164025621⟩,
  ⟨fill 0x180018000ec01b2, fill 0x1210121004887422⟩,
  ⟨fill 0x680068003900b0, fill 0x7ec07ec02a810264⟩,
  ⟨fill 0xc800c8004801c0, fill 0x7ca07ca07e901300⟩], [
  ⟨0, 1, fill 0x12c212c224f01134⟩,
  ⟨0, 2, fill 0x16a216a224f016a2⟩,
  ⟨0, 3, fill 0x7d207d224091216⟩,
  ⟨1, 2, fill 0x1221122124f007a1⟩,
  ⟨1, 3, fill 0x12c212c204831221⟩,
  ⟨2, 3, fill 0x11931193208a1221⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1541


namespace Levine.ChartWalshPrice.SignedPivot5_1541

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 1541 2 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1541
