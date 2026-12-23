import Levine.ChartWalshData.SignedPivot4_2426Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_2426

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0xaf003d00db007b005a00e9006800c500d40052]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x7100710071007100710071007100ea00790071007100ea007100e200710071, fill 0x56015601560156015601560156013e822981560156013e825601410256015601⟩,
  ⟨fill 0xe200e200e200e200e200e200ea007900ea00ea00f4007900e2007100e200f4, fill 0x4102410241024102410241023e8229813e823e825f0829814102560141025f08⟩,
  ⟨fill 0xf400f400f400f400f400f4006800c000c0004800e200c000f40008000800e2, fill 0x5f085f085f085f085f085f087cc0272027207c84410227205f087f807f804102⟩,
  ⟨fill 0x40004000400040004000400000000000000000004800000048009400500050, fill 0x3040304030403040304030400000000000000007c8400007c845c4803100310⟩], [
  ⟨0, 1, fill 0x43884388438843884388438844c82378236c448c0976233c4568458043884212⟩,
  ⟨0, 2, fill 0x42764276427642764276427606be2185229206fa453821c10976000042324388⟩,
  ⟨0, 3, fill 0x43884388438843884388438800000000000000004a1a00004a4a458043884388⟩,
  ⟨1, 2, fill 0x4175417541754175417541754635228621914671000022c20000092a41314111⟩,
  ⟨1, 3, fill 0x43884388438843884388438800000000000000000303000045684aa243880303⟩,
  ⟨2, 3, fill 0x303030303030303030303030000000000000000453800000303030303034388⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2426


namespace Levine.ChartWalshPrice.SignedPivot4_2426

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 2426 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2426


namespace Levine.ChartWalshPrice.SignedPivot4_2426

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 16) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2426


namespace Levine.ChartWalshPrice.SignedPivot4_2426

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 2426 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2426
