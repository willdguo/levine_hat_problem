import Levine.ChartWalshData.SignedPivot5_846Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot5_846

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 846 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_846


namespace Levine.ChartWalshPrice.SignedPivot5_846

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 846 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_846


namespace Levine.ChartWalshPrice.SignedPivot5_846

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 1 0

def blocks := masks 9 1 [
  0x590033]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x1520151, fill 0x23221011⟩,
  ⟨fill 0x1a40184, fill 0x30283038⟩,
  ⟨fill 0xc800c8, fill 0x72807280⟩,
  ⟨fill 0x92, fill 0x6a22⟩], [
  ⟨0, 1, fill 0x32810000⟩,
  ⟨0, 2, fill 0x30290000⟩,
  ⟨0, 3, fill 0x1094⟩,
  ⟨1, 2, fill 0x22222222⟩,
  ⟨1, 3, fill 0x2215⟩,
  ⟨2, 3, fill 0x3029⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_846


namespace Levine.ChartWalshPrice.SignedPivot5_846

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 846 1 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_846
