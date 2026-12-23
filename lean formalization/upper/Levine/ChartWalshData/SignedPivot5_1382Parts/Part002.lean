import Levine.ChartWalshData.SignedPivot5_1382Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_1382

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 1382 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1382


namespace Levine.ChartWalshPrice.SignedPivot5_1382

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 1382 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1382


namespace Levine.ChartWalshPrice.SignedPivot5_1382

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 1 0

def blocks := masks 9 1 [
  0x1150066,
  0x9b0178]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x990111, fill 0x2e814501⟩,
  ⟨fill 0x13200b2, fill 0x76026202⟩,
  ⟨fill 0xc801a4, fill 0x7a906c48⟩,
  ⟨fill 0x188, fill 0x6b80⟩], [
  ⟨0, 1, fill 0x12bc643c⟩,
  ⟨0, 2, fill 0x160261a0⟩,
  ⟨1, 2, fill 0x6854634⟩,
  ⟨2, 3, fill 0x323⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1382


namespace Levine.ChartWalshPrice.SignedPivot5_1382

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 1382 1 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1382
