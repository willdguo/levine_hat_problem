import Levine.ChartWalshData.SignedPivot5_3122Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_3122

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 3122 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3122


namespace Levine.ChartWalshPrice.SignedPivot5_3122

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 3122 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3122


namespace Levine.ChartWalshPrice.SignedPivot5_3122

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0x165]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x62, fill 0x6702⟩,
  ⟨fill 0x171, fill 0x7401⟩,
  ⟨fill 0x8, fill 0x7f80⟩,
  ⟨fill 0x1f4, fill 0x5b08⟩], [
  ⟨0, 1, fill 0x51fc⟩,
  ⟨0, 2, fill 0x1801⟩,
  ⟨0, 3, fill 0x4c80⟩,
  ⟨1, 3, fill 0x45f6⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3122


namespace Levine.ChartWalshPrice.SignedPivot5_3122

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 3122 0 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3122
