import Levine.ChartWalshData.SignedPivot5_4245Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_4245

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 4245 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_4245


namespace Levine.ChartWalshPrice.SignedPivot5_4245

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 4245 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_4245


namespace Levine.ChartWalshPrice.SignedPivot5_4245

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 1 0

def blocks := masks 9 1 [
  0x970095]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x110062, fill 0x55416002⟩,
  ⟨fill 0x480011, fill 0x79805541⟩,
  ⟨fill 0x1400048, fill 0x64047980⟩,
  ⟨fill 0x140, fill 0x6404⟩], [
  ⟨0, 1, fill 0x66340000⟩,
  ⟨0, 2, fill 0x61806001⟩,
  ⟨0, 3, fill 0x6001⟩,
  ⟨1, 2, fill 0x47196634⟩,
  ⟨1, 3, fill 0x6180⟩,
  ⟨2, 3, fill 0x271a⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_4245


namespace Levine.ChartWalshPrice.SignedPivot5_4245

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 4245 1 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_4245
