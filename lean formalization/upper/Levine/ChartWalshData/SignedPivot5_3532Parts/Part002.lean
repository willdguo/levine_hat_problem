import Levine.ChartWalshData.SignedPivot5_3532Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 3532 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3532


namespace Levine.ChartWalshPrice.SignedPivot5_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 3532 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3532


namespace Levine.ChartWalshPrice.SignedPivot5_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 2 0

def blocks := masks 9 2 [
  0xa6016601660011,
  0xb001a0166]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x22001900190102, fill 0x66222ac12ac12642⟩,
  ⟨fill 0x148004a004a0148, fill 0x3e8018c218c23e80⟩,
  ⟨fill 0x34008000800151, fill 0x78281e041e041441⟩], [
  ⟨0, 1, fill 0x287d1a141a0c1461⟩,
  ⟨0, 2, fill 0x2a80186a186a1684⟩,
  ⟨1, 2, fill 0x22770a610a61066a⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3532


namespace Levine.ChartWalshPrice.SignedPivot5_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 3532 2 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3532
