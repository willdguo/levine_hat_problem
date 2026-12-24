import Levine.ChartWalshData.SignedPivot4_4412Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_4412

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 4412 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_4412


namespace Levine.ChartWalshPrice.SignedPivot4_4412

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 4412 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_4412


namespace Levine.ChartWalshPrice.SignedPivot4_4412

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 0 0

def blocks := masks 8 0 [
  0xc1]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0xd2, fill 0x7232⟩,
  ⟨fill 0xc4, fill 0x6c38⟩,
  ⟨fill 0xe8, fill 0x6a80⟩], [
  ⟨0, 1, fill 0x2a81⟩,
  ⟨0, 2, fill 0x281d⟩,
  ⟨1, 2, fill 0x2216⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4412


namespace Levine.ChartWalshPrice.SignedPivot4_4412

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 4412 0 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4412
