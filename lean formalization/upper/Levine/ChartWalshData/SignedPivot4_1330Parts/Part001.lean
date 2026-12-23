import Levine.ChartWalshData.SignedPivot4_1330Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_1330

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0xef00ef00ef00ef00ef00ae006d006b002a00e900d7002500e300d1006100f2,
  0x3c]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x310031003100310031003900f20031003900b200310012003100b200f20031, fill 0x550155015501550155012a81722255012a817522550166625501752272225501⟩,
  ⟨fill 0xf200f200f200f200f200ba00310064006c006400f200710064002400640064, fill 0x722272227222722272220aa255017f2800a87f28722252017f2878287f287f28⟩,
  ⟨fill 0xa000a000a000a000a000240080008000f200480008004800f2000800310058, fill 0x13401340134013401340782813101310722278807f80788072227f8055017884⟩,
  ⟨fill 0x4800c000a00050000000a00000008000a8, fill 0x788014101340070400001340000013106cc0⟩,
  ⟨fill 0xa80000000000000000000000000000, fill 0x6cc00000000000000000000000000000⟩], [
  ⟨0, 1, fill 0x13d813d813d813d813d8282813d80a9003e00ac013d8709813f219d412410000⟩,
  ⟨0, 2, fill 0x5212521252125212521208a25141168810381918115653111138187913d80550⟩,
  ⟨0, 3, fill 0x1948154212b913d80000079a000003291114⟩,
  ⟨0, 4, fill 0x69a0000000000000000000000000000⟩,
  ⟨1, 2, fill 0x51115111511151115111289152420cc313110000125563021211117611420983⟩,
  ⟨1, 3, fill 0x154208a213d8000007b0000007e00983⟩,
  ⟨1, 4, fill 0x5b30000000000000000000000000000⟩,
  ⟨2, 3, fill 0x194800001918030300000329000007ca1c08⟩,
  ⟨2, 4, fill 0x3290000000000000000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1330


namespace Levine.ChartWalshPrice.SignedPivot4_1330

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 1330 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1330


namespace Levine.ChartWalshPrice.SignedPivot4_1330

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 16) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1330


namespace Levine.ChartWalshPrice.SignedPivot4_1330

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 1330 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1330
