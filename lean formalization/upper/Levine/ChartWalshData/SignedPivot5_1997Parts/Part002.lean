import Levine.ChartWalshData.SignedPivot5_1997Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_1997

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 1997 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1997


namespace Levine.ChartWalshPrice.SignedPivot5_1997

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 1997 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1997


namespace Levine.ChartWalshPrice.SignedPivot5_1997

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 4 0

def blocks := masks 9 4 [
  0x1120112011201120112011201e2015200f200a2004200f20042013300930173,
  0x1f9014900e900e900e90059005900d800d80145]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x1710171017101710171017101e401e4016401ec0104016c0184005100390071, fill 0x122112211221122112211221170817083f0868883e484088164854412a815411⟩,
  ⟨fill 0xa400a400a400a400a400a400b10051003100b900310031003101e4013a0088, fill 0x5028502850285028502850287d0154415501028155015501550117085f825780⟩,
  ⟨fill 0x88008800880088008800880140014001c0013a01a001ba01200120014801a4, fill 0x578057805780578057805780472047206f205f826e6077824660466038a01618⟩,
  ⟨fill 0x148000001c80000000000000000, fill 0x38a0000010a00000000000000000⟩], [
  ⟨0, 1, fill 0x5280528052805280528052804374452243740a92447250d64472066430fc061c⟩,
  ⟨0, 2, fill 0x5028502850285028502850285155540551551221548140a15405168812da46a0⟩,
  ⟨0, 3, fill 0x50d3000050d60000000000000000⟩,
  ⟨1, 2, fill 0x122112211221122112211221135c150a135c0000145a5028145a144522dd4415⟩,
  ⟨1, 3, fill 0xa92000050d60000000000000000⟩,
  ⟨2, 3, fill 0x4209000010890000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1997


namespace Levine.ChartWalshPrice.SignedPivot5_1997

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 1997 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1997
