import Levine.ChartWalshData.SignedPivot5_1985Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_1985

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 1985 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1985


namespace Levine.ChartWalshPrice.SignedPivot5_1985

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 1985 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1985


namespace Levine.ChartWalshPrice.SignedPivot5_1985

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0x177]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xf1, fill 0x4c01⟩,
  ⟨fill 0x132, fill 0x822⟩,
  ⟨fill 0x190, fill 0x7604⟩,
  ⟨fill 0x24, fill 0x7828⟩], [
  ⟨0, 2, fill 0x588a⟩,
  ⟨0, 3, fill 0x5494⟩,
  ⟨1, 2, fill 0x971⟩,
  ⟨2, 3, fill 0x4422⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1985


namespace Levine.ChartWalshPrice.SignedPivot5_1985

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 1985 0 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1985
