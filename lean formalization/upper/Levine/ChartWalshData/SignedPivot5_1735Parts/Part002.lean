import Levine.ChartWalshData.SignedPivot5_1735Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_1735

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 1735 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1735


namespace Levine.ChartWalshPrice.SignedPivot5_1735

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 1735 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1735


namespace Levine.ChartWalshPrice.SignedPivot5_1735

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 2 0

def blocks := masks 9 2 [
  0x149003300530053,
  0x640034]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0xb2005101110031, fill 0x6e22544165415501⟩,
  ⟨fill 0x24008401880188, fill 0x7828706847804780⟩,
  ⟨fill 0xf100c800120132, fill 0x5c01768066625622⟩], [
  ⟨0, 1, fill 0x1d51348006461e12⟩,
  ⟨0, 2, fill 0x19f8304c07840784⟩,
  ⟨1, 2, fill 0xcf21d5105411d15⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1735


namespace Levine.ChartWalshPrice.SignedPivot5_1735

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 1735 2 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1735
