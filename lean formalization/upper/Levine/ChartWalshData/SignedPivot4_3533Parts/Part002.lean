import Levine.ChartWalshData.SignedPivot4_3533Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_3533

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 3533 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3533


namespace Levine.ChartWalshPrice.SignedPivot4_3533

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 3533 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3533


namespace Levine.ChartWalshPrice.SignedPivot4_3533

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 2 0

def blocks := masks 8 2 [
  0x9d009100f30092,
  0x3e005c005c]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x220022007100f1, fill 0x6602660254015221⟩,
  ⟨fill 0x710071003400b4, fill 0x5401540178087e28⟩,
  ⟨fill 0x340068002200a2, fill 0x78087ec066026022⟩,
  ⟨fill 0xd800000048, fill 0x789000007ea4⟩,
  ⟨fill 0x68, fill 0x7ec0⟩], [
  ⟨0, 1, fill 0x702c524064422660⟩,
  ⟨0, 2, fill 0x54111089704c223c⟩,
  ⟨0, 3, fill 0x44c800000498⟩,
  ⟨0, 4, fill 0x2b6⟩,
  ⟨1, 2, fill 0x6412029a54412061⟩,
  ⟨1, 3, fill 0x44c800000000⟩,
  ⟨1, 4, fill 0x2213⟩,
  ⟨2, 3, fill 0x299⟩,
  ⟨2, 4, fill 0x20a5⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3533


namespace Levine.ChartWalshPrice.SignedPivot4_3533

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 3533 2 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3533
