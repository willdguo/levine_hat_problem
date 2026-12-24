import Levine.ChartWalshData.SignedPivot4_3752Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_3752

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 3 0

def blocks := masks 8 3 [
  0x2e00d300d2001200e100f7005600a6,
  0x7900d80048]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xd100d1009400a4007200e200d90011, fill 0x4141414169686918631272023ec15541⟩,
  ⟨fill 0xe2009400c800c800a4001100e20022, fill 0x720269686b806b806918554172026602⟩,
  ⟨fill 0x3400c80042007200c800b400880048, fill 0x78086b80636263126b80690c6e847a84⟩,
  ⟨fill 0x680042000000000000000000000000, fill 0x7ae06362000000000000000000000000⟩], [
  ⟨0, 1, fill 0x547401d4033703370ba061b442a45234⟩,
  ⟨0, 2, fill 0x547400000b900ba4093d5131520a460a⟩,
  ⟨0, 3, fill 0x1d4000000000000000000000000⟩,
  ⟨1, 2, fill 0x4a210337093d093d0337700212815421⟩,
  ⟨1, 3, fill 0x8490a45000000000000000000000000⟩,
  ⟨2, 3, fill 0x243093d000000000000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3752


namespace Levine.ChartWalshPrice.SignedPivot4_3752

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 3752 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3752


namespace Levine.ChartWalshPrice.SignedPivot4_3752

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 8) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3752


namespace Levine.ChartWalshPrice.SignedPivot4_3752

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 3752 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3752
