import Levine.ChartWalshData.SignedPivot5_1081Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_1081

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 1081 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1081


namespace Levine.ChartWalshPrice.SignedPivot5_1081

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 1081 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1081


namespace Levine.ChartWalshPrice.SignedPivot5_1081

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 2 0

def blocks := masks 9 2 [
  0x19300f301930143,
  0x144014400d400d4]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x1f100b100710071, fill 0x6641440156415641⟩,
  ⟨fill 0x1c801c801c801c8, fill 0x4c804c804c804c80⟩,
  ⟨fill 0x12001201920192, fill 0x6662666256625662⟩,
  ⟨fill 0x1a401a401a40164, fill 0x4868486848685a28⟩], [
  ⟨0, 1, fill 0x484c4408484c4844⟩,
  ⟨0, 2, fill 0x440800000000⟩,
  ⟨0, 3, fill 0x4c8000004c804c80⟩,
  ⟨1, 2, fill 0x650c210065006d⟩,
  ⟨1, 3, fill 0x4422442244224422⟩,
  ⟨2, 3, fill 0x4c8000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1081


namespace Levine.ChartWalshPrice.SignedPivot5_1081

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 1081 2 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1081
