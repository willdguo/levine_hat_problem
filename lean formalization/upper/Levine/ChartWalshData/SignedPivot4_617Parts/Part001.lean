import Levine.ChartWalshData.SignedPivot4_617Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_617

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 617 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_617


namespace Levine.ChartWalshPrice.SignedPivot4_617

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 617 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_617


namespace Levine.ChartWalshPrice.SignedPivot4_617

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 1 0

def blocks := masks 8 1 [
  0x1f]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x310031, fill 0x55015501⟩,
  ⟨fill 0xb200b2, fill 0x64026402⟩,
  ⟨fill 0x64006c, fill 0x79080688⟩,
  ⟨fill 0x18, fill 0x7f84⟩], [
  ⟨0, 1, fill 0x61f8257c⟩,
  ⟨0, 2, fill 0x64824484⟩,
  ⟨0, 3, fill 0x208a⟩,
  ⟨1, 2, fill 0x45f14484⟩,
  ⟨1, 3, fill 0x1f9⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_617


namespace Levine.ChartWalshPrice.SignedPivot4_617

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 617 1 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_617
