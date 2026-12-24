import Levine.ChartWalshData.SignedPivot5_2955Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot5_2955

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 2955 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2955


namespace Levine.ChartWalshPrice.SignedPivot5_2955

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 2955 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2955


namespace Levine.ChartWalshPrice.SignedPivot5_2955

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0x1b3]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x131, fill 0x2d01⟩,
  ⟨fill 0x1f4, fill 0x308⟩,
  ⟨fill 0x8, fill 0x7f80⟩,
  ⟨fill 0x1e2, fill 0x1d02⟩], [
  ⟨0, 1, fill 0x784⟩,
  ⟨0, 2, fill 0x125a⟩,
  ⟨0, 3, fill 0x31ac⟩,
  ⟨1, 3, fill 0x784⟩,
  ⟨2, 3, fill 0x2259⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2955


namespace Levine.ChartWalshPrice.SignedPivot5_2955

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 2955 0 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2955
