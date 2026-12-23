import Levine.ChartWalshData.SignedPivot4_488Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_488

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 5 0

def blocks := masks 8 5 [
  0x4c004c004c004c004c004c004c004c004c004c004c004c004c004c004c004c002c00ca009a004900970047002500c40024001400a3009300e1009100410021]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xb200b200b200b200b200b200b200b200b200b200b200b200b200b200b200b200ba00d1002400b2007100d1001200d1001200b50091007100b200f200b20012, fill 0x77027702770277027702770277027702770277027702770277027702770277020882470178487702566147016662470166623c49440156617702740277026662⟩,
  ⟨fill 0x640064006400640064006400640064006400640064006400640064006400640024002400ba0024001200f2007100f20048004800e4002400640024002400c4, fill 0x7b487b487b487b487b487b487b487b487b487b487b487b487b487b487b487b48784878480882784866627402566174027c807c806a1878487b48784878486a28⟩,
  ⟨fill 0x4800480048004800480048004800480048004800480048004800480048004800c000b20058008000480080004800c0002400340048004800c0007100800048, fill 0x7c807c807c807c807c807c807c807c807c807c807c807c807c807c807c807c80125077027c8411507c8011507c8012507848784c7c807c801250566111507c80⟩,
  ⟨fill 0xa800c0008800000000006400000064000000000032000000a0000000000000, fill 0x6ee012506ed0000000007b4800007b4800000000665200001160000000000000⟩], [
  ⟨0, 1, fill 0x1cb11cb11cb11cb11cb11cb11cb11cb11cb11cb11cb11cb11cb11cb11cb11cb100000330000011f1348c5188349052882858480c00001c860330144111712c81⟩,
  ⟨0, 2, fill 0x19081908190819081908190819081908190819081908190819081908190819080888000008f03048243610c2143910c22c814c804408184a0348304830482829⟩,
  ⟨0, 3, fill 0x418818840000000044700000447000000000440800000348000000000000⟩,
  ⟨1, 2, fill 0x15031503150315031503150315031503150315031503150315031503150315030b6211c108883103143901c1242a02c124530c0b4412144102e2348631832422⟩,
  ⟨1, 3, fill 0x13505202088800000000447000004470000000004c80000001d2000000000000⟩,
  ⟨2, 3, fill 0x10c211c110c200000000000000000000000000000c1100000348000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_488


namespace Levine.ChartWalshPrice.SignedPivot4_488

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 488 5 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_488


namespace Levine.ChartWalshPrice.SignedPivot4_488

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 32) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_488


namespace Levine.ChartWalshPrice.SignedPivot4_488

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 488 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_488
