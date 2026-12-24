import Levine.ChartWalshData.SignedPivot4_4675Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_4675

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 2 0

def blocks := masks 8 2 [
  0x1b0014]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x310031003100c2, fill 0x5401540154015002⟩,
  ⟨fill 0xc200c200dc0008, fill 0x5002500231887f80⟩,
  ⟨fill 0xd400d400ca0040, fill 0x4e084e082f821404⟩,
  ⟨fill 0x400040005800d4, fill 0x140414046b904e08⟩], [
  ⟨0, 1, fill 0x501c501c00005629⟩,
  ⟨0, 2, fill 0x44164416501c5481⟩,
  ⟨0, 3, fill 0x140a140a140a52a5⟩,
  ⟨1, 2, fill 0x5481548112a55629⟩,
  ⟨1, 3, fill 0x5481548112a54407⟩,
  ⟨2, 3, fill 0x54815481448c16a2⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4675


namespace Levine.ChartWalshPrice.SignedPivot4_4675

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 4675 2 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4675


namespace Levine.ChartWalshPrice.SignedPivot4_4675

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 4) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4675


namespace Levine.ChartWalshPrice.SignedPivot4_4675

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 4675 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4675
