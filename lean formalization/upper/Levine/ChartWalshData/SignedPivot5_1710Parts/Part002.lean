import Levine.ChartWalshData.SignedPivot5_1710Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_1710

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 1710 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1710


namespace Levine.ChartWalshPrice.SignedPivot5_1710

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 1710 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1710


namespace Levine.ChartWalshPrice.SignedPivot5_1710

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 2 0

def blocks := masks 9 2 [
  0x1d501c500650143]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xb2019201f20051, fill 0x60024a424b025441⟩,
  ⟨fill 0x171005100310084, fill 0x7e01544155017e48⟩,
  ⟨fill 0x148008400080192, fill 0x54807e487f804a42⟩,
  ⟨fill 0x1800180018000a0, fill 0x2c202c202c200660⟩], [
  ⟨0, 1, fill 0x61a40dd80dd80000⟩,
  ⟨0, 2, fill 0x650d0971097107f8⟩,
  ⟨0, 3, fill 0x650d0dd80dd813d8⟩,
  ⟨1, 2, fill 0x6c2004f2056a0000⟩,
  ⟨1, 3, fill 0x75840dd80dd81983⟩,
  ⟨2, 3, fill 0x1d0d0d830c1b0dd8⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1710


namespace Levine.ChartWalshPrice.SignedPivot5_1710

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 1710 2 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1710
