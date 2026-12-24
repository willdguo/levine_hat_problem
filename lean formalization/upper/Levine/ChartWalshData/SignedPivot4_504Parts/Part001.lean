import Levine.ChartWalshData.SignedPivot4_504Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_504

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 5 0

def blocks := masks 8 5 [
  0xef009f003f002f009e006e003e00ed009d002d001d006c003c003b001b00da003a00d90039003800570037001600550015001400e30022001200b4,
  0x2b]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x71007100f1007100f9007100f10071007100d200d200d2005a0071007100f90071007100710052005a007100b10051009500d20036009500f1005100610071, fill 0x562156215f21562120a156215f21562156216c226c226c221aa25621562120a156215621562165221aa256215c61561124296c221e2a24295f21561156255621⟩,
  ⟨fill 0xd200d20052005200d2005a005200d200d200f1007100710071005a005a00d200e400e4006c00e400f9005a001200d200d200b100710036006400c400e400da, fill 0x6c226c22652265226c221aa265226c226c225f215621562156211aa21aa26c22720872080488720820a11aa266626c226c225c6156211e2a7b087238720813a2⟩,
  ⟨fill 0xe400e400e400e400e400e400e4006c00e400e400e400e40098004800e4009800d200d200d200f100980098008800e400880088008800880052008800d2006c, fill 0x72087208720872087208720872080488720872087208720876847cc0720876846c226c226c225f2176847684768072087680768076807680652276806c220488⟩,
  ⟨fill 0x9800a8000000a8000000000000000000000000009800000000000000980000000000000000000000f4000000f4000000000000000000a8, fill 0x768476b0000076b00000000000000000000000007684000000000000768400000000000000000000720c0000720c000000000000000076b0⟩], [
  ⟨0, 1, fill 0x62c862c862c862c8609442d062c82618625c62c862c8625806c414d042d424946032603204b0427122dc06d4168462c844083480424c26c0212226c0603204b0⟩,
  ⟨0, 2, fill 0x603260326032603260322270603204b06032427142714271067910ba2270243a624c62c8265c62c820b902fa063e6482443614396001064a23d8225862c804b0⟩,
  ⟨0, 3, fill 0x208a0000208a000000000000000000000000208a000000000000208a000000000000000000000000000022700000000000000000042a⟩,
  ⟨1, 2, fill 0x427142714271427122704271427104b0427160326032603202fa1439427120b94271427104b0603202fa0679143946c10674243a0000240903610651427104b0⟩,
  ⟨1, 3, fill 0x2c90000000002c9000000000000000000000000000000000000000000000000000000000000000002c9000002fa000000000000000000a9⟩,
  ⟨2, 3, fill 0x2c90000000000000000000000000000000000000000000000000483⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_504


namespace Levine.ChartWalshPrice.SignedPivot4_504

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 504 5 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_504


namespace Levine.ChartWalshPrice.SignedPivot4_504

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def guard (a b : ℕ) := decide (a < 32) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_504


namespace Levine.ChartWalshPrice.SignedPivot4_504

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 4 504 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_504
