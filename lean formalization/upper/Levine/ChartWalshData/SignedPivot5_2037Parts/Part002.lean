import Levine.ChartWalshData.SignedPivot5_2037Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_2037

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 2037 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2037


namespace Levine.ChartWalshPrice.SignedPivot5_2037

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 2037 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2037


namespace Levine.ChartWalshPrice.SignedPivot5_2037

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0x1e5]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xb2, fill 0x6202⟩,
  ⟨fill 0x31, fill 0x5501⟩,
  ⟨fill 0x8, fill 0x7f80⟩,
  ⟨fill 0x1a4, fill 0x1e08⟩], [
  ⟨0, 1, fill 0x46b0⟩,
  ⟨0, 2, fill 0x4209⟩,
  ⟨0, 3, fill 0x46b0⟩,
  ⟨1, 2, fill 0x445a⟩,
  ⟨1, 3, fill 0x46b0⟩,
  ⟨2, 3, fill 0x653⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2037


namespace Levine.ChartWalshPrice.SignedPivot5_2037

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 2037 0 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2037
