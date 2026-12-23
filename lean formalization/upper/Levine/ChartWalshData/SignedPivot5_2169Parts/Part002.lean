import Levine.ChartWalshData.SignedPivot5_2169Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_2169

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 2169 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2169


namespace Levine.ChartWalshPrice.SignedPivot5_2169

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 2169 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2169


namespace Levine.ChartWalshPrice.SignedPivot5_2169

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 1 0

def blocks := masks 9 1 [
  0x1930193,
  0x18d013d]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x390039, fill 0x2a812a81⟩,
  ⟨fill 0x6c0064, fill 0x6887908⟩,
  ⟨fill 0x1b201ba, fill 0x1c026382⟩,
  ⟨fill 0x1c00000, fill 0x7b100000⟩], [
  ⟨0, 1, fill 0xe0021b6⟩,
  ⟨0, 2, fill 0x1458296c⟩,
  ⟨0, 3, fill 0x12820000⟩,
  ⟨1, 2, fill 0x2895⟩,
  ⟨1, 3, fill 0xa870000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2169


namespace Levine.ChartWalshPrice.SignedPivot5_2169

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 2169 1 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2169
