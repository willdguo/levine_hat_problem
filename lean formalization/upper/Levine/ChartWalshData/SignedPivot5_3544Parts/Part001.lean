import Levine.ChartWalshData.SignedPivot5_3544Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot5_3544

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 3 0

def blocks := masks 9 3 [
  0x13c013c013c013c01bb0095006501b1,
  0xfb001b01aa]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xb100b100b100b100b1001100b101bc, fill 0x77017701770177017701554177017588⟩,
  ⟨fill 0x1a201a201a201a201a2004200ea00ea, fill 0x1402140214021402140267423a823a82⟩,
  ⟨fill 0x1d001d001d001d001c0005401bc00b1, fill 0x73107310731073107304794875887701⟩,
  ⟨fill 0x1480148014801480148000000000000, fill 0x2e802e802e802e802e80000000000000⟩], [
  ⟨0, 1, fill 0x175c175c175c175c175c30f811b81345⟩,
  ⟨0, 2, fill 0x12ae12ae12ae12ae12da2476128612c2⟩,
  ⟨0, 3, fill 0x175c175c175c175c175c000000000000⟩,
  ⟨1, 2, fill 0x15a115a115a115a115a114e1134511b8⟩,
  ⟨1, 3, fill 0x162d162d162d162d1659000000000000⟩,
  ⟨2, 3, fill 0x70f070f070f070f077b000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3544


namespace Levine.ChartWalshPrice.SignedPivot5_3544

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 3544 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3544


namespace Levine.ChartWalshPrice.SignedPivot5_3544

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 8) && (lane 9 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3544


namespace Levine.ChartWalshPrice.SignedPivot5_3544

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 5 3544 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns5 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3544
