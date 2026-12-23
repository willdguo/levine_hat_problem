import Levine.ChartWalshData.SignedPivot5_2298Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_2298

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 2298 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2298


namespace Levine.ChartWalshPrice.SignedPivot5_2298

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 2298 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2298


namespace Levine.ChartWalshPrice.SignedPivot5_2298

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 2 0

def blocks := masks 9 2 [
  0x33003300610061,
  0xb200c2,
  0xb8]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x51005100f20031, fill 0x5461546161025501⟩,
  ⟨fill 0x92009200310072, fill 0x6062606255016702⟩,
  ⟨fill 0x100010001000100, fill 0x7800780078007800⟩], [
  ⟨0, 1, fill 0x7800780078007800⟩,
  ⟨0, 2, fill 0x6036603651a9612e⟩,
  ⟨1, 2, fill 0x5035503561aa512d⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2298


namespace Levine.ChartWalshPrice.SignedPivot5_2298

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 2298 2 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2298
