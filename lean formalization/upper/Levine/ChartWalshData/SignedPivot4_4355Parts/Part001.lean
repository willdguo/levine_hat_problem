import Levine.ChartWalshData.SignedPivot4_4355Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_4355

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 4355 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_4355


namespace Levine.ChartWalshPrice.SignedPivot4_4355

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 4355 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_4355


namespace Levine.ChartWalshPrice.SignedPivot4_4355

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 3 0

def blocks := masks 8 3 [
  0xce00ce00ce00cd00db004800c60046]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x310031003100e20031003100310031, fill 0x54015401540119025401540154015401⟩,
  ⟨fill 0xea00ea00ea003900fc00ea004200e2, fill 0x6682668266822b817888668262221902⟩,
  ⟨fill 0xfc00fc00fc00fc00ea00fc00080008, fill 0x7888788878887888668278887f807f80⟩,
  ⟨fill 0x5400f4, fill 0x7c280708⟩], [
  ⟨0, 1, fill 0x50bc50bc50bc18bc4492509c000015c0⟩,
  ⟨0, 2, fill 0x44824482448209e150ac44a24402142a⟩,
  ⟨0, 3, fill 0x440215c0⟩,
  ⟨1, 2, fill 0x542154215421194254315401443c1768⟩,
  ⟨1, 3, fill 0x469413e1⟩,
  ⟨2, 3, fill 0x6350563⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4355


namespace Levine.ChartWalshPrice.SignedPivot4_4355

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 4355 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4355
