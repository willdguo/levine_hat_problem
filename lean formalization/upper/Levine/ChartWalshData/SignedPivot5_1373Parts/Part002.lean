import Levine.ChartWalshData.SignedPivot5_1373Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 1373 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1373


namespace Levine.ChartWalshPrice.SignedPivot5_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 1373 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1373


namespace Levine.ChartWalshPrice.SignedPivot5_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 2 0

def blocks := masks 9 2 [
  0xd801d501e30031,
  0xd8]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x15100b2009100b2, fill 0x2c01640257016402⟩,
  ⟨fill 0xb201510064014c, fill 0x64022c0179087ea8⟩,
  ⟨fill 0x100000801720151, fill 0x78107f801f022c01⟩,
  ⟨fill 0x1d000000100, fill 0x7b0400007810⟩], [
  ⟨0, 1, fill 0x697068cc0ba22510⟩,
  ⟨0, 2, fill 0x644e097149984c4c⟩,
  ⟨0, 3, fill 0x25f000002c4d⟩,
  ⟨1, 2, fill 0x2c4d417243a15d10⟩,
  ⟨1, 3, fill 0x25f000002802⟩,
  ⟨2, 3, fill 0x1c4e⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1373


namespace Levine.ChartWalshPrice.SignedPivot5_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 1373 2 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1373
