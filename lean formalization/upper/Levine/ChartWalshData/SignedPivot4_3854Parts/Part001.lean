import Levine.ChartWalshData.SignedPivot4_3854Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_3854

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 3 0

def blocks := masks 8 3 [
  0x9d009d009d004600e3006200910064,
  0x6c0058]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x620062006200110051001100b40019, fill 0x6002600260025541534155416b282ac1⟩,
  ⟨fill 0x11001100110008007400740011006a, fill 0x5541554155417f807e087e0855411f82⟩,
  ⟨fill 0x340034003400a000c000800060003c, fill 0x78087808780813441520132006640788⟩,
  ⟨fill 0xa800a800a800000000000000480080, fill 0x6cc46cc46cc400000000000079801320⟩], [
  ⟨0, 1, fill 0x35c15a213a2198002a0⟩,
  ⟨0, 2, fill 0x600160016001078016881688000009b2⟩,
  ⟨0, 3, fill 0x6001600160010000000000001124039a⟩,
  ⟨1, 2, fill 0x48564856485605691397159700001980⟩,
  ⟨1, 3, fill 0x581a581a581a00000000000009440315⟩,
  ⟨2, 3, fill 0x30623062306200000000000000791187⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3854


namespace Levine.ChartWalshPrice.SignedPivot4_3854

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 3854 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3854


namespace Levine.ChartWalshPrice.SignedPivot4_3854

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 8) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3854


namespace Levine.ChartWalshPrice.SignedPivot4_3854

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 3854 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3854
