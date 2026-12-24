import Levine.ChartWalshData.SignedPivot5_2755Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot5_2755

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 2755 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2755


namespace Levine.ChartWalshPrice.SignedPivot5_2755

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 2755 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2755


namespace Levine.ChartWalshPrice.SignedPivot5_2755

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0x173]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x91, fill 0x5641⟩,
  ⟨fill 0x34, fill 0x7848⟩,
  ⟨fill 0x88, fill 0x7c80⟩], [
  ⟨0, 1, fill 0x1c86⟩,
  ⟨0, 2, fill 0x187e⟩,
  ⟨1, 2, fill 0x1471⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2755


namespace Levine.ChartWalshPrice.SignedPivot5_2755

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 2755 0 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2755
