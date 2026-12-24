import Levine.ChartWalshData.SignedPivot4_4542Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_4542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 1 0

def blocks := masks 8 1 [
  0xaa]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x310099, fill 0x54013881⟩,
  ⟨fill 0x420054, fill 0x60227e28⟩,
  ⟨fill 0x5400ea, fill 0x7e280ca2⟩,
  ⟨fill 0xa80000, fill 0x6c800000⟩], [
  ⟨0, 1, fill 0x443c08a2⟩,
  ⟨0, 2, fill 0x8a21928⟩,
  ⟨0, 3, fill 0x595e0000⟩,
  ⟨1, 2, fill 0x19d5⟩,
  ⟨1, 3, fill 0x443c0000⟩,
  ⟨2, 3, fill 0x11770000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4542


namespace Levine.ChartWalshPrice.SignedPivot4_4542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 4542 1 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4542


namespace Levine.ChartWalshPrice.SignedPivot4_4542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 2) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4542


namespace Levine.ChartWalshPrice.SignedPivot4_4542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 4542 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4542
