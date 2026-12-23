import Levine.ChartWalshData.SignedPivot4_2874Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2874

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 2874 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2874


namespace Levine.ChartWalshPrice.SignedPivot4_2874

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 2874 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2874


namespace Levine.ChartWalshPrice.SignedPivot4_2874

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 1 0

def blocks := masks 8 1 [
  0xc500e3]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x3200b4, fill 0x66123c28⟩,
  ⟨fill 0x6100c8, fill 0x54113a80⟩,
  ⟨fill 0xc800a0, fill 0x3a804444⟩,
  ⟨fill 0x940082, fill 0x3c482242⟩], [
  ⟨0, 1, fill 0x17002714⟩,
  ⟨0, 2, fill 0x18010000⟩,
  ⟨0, 3, fill 0xd942a80⟩,
  ⟨1, 2, fill 0xa0a054a⟩,
  ⟨1, 3, fill 0xd942854⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2874


namespace Levine.ChartWalshPrice.SignedPivot4_2874

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 2874 1 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2874
