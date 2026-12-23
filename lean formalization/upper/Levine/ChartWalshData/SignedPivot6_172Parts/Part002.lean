import Levine.ChartWalshData.SignedPivot6_172Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot6_172

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 6 172 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_172


namespace Levine.ChartWalshPrice.SignedPivot6_172

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 6 172 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_172


namespace Levine.ChartWalshPrice.SignedPivot6_172

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 10 0 0

def blocks := masks 10 0 [
  0x93,
  0x1c9]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x164, fill 0x5808⟩,
  ⟨fill 0x71, fill 0x5501⟩,
  ⟨fill 0x152, fill 0x4602⟩,
  ⟨fill 0x308, fill 0x1f80⟩], [
  ⟨0, 1, fill 0x4c60⟩,
  ⟨0, 2, fill 0x5461⟩,
  ⟨1, 2, fill 0x5260⟩,
  ⟨1, 3, fill 0xa0a⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_172


namespace Levine.ChartWalshPrice.SignedPivot6_172

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 6 172 0 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_172
