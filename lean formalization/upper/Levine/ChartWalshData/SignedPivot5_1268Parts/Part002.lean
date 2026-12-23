import Levine.ChartWalshData.SignedPivot5_1268Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_1268

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 1268 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1268


namespace Levine.ChartWalshPrice.SignedPivot5_1268

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 1268 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1268


namespace Levine.ChartWalshPrice.SignedPivot5_1268

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 3 0

def blocks := masks 9 3 [
  0x1930193019300e70115014500750115,
  0x16c016c016c002b0149011901190079]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x59005900590059013a00d1019901b2, fill 0x2a812a812a812a8158c252016cc12042⟩,
  ⟨fill 0x1e401e401e400f200d1009801d00059, fill 0x3e083e083e0861025201788446442a81⟩,
  ⟨fill 0x1880188018801ec01d00148002401d0, fill 0x399039903990418846443ec078484644⟩,
  ⟨fill 0x1a800000000010800c8, fill 0x39a0000000003e9078d0⟩,
  ⟨fill 0x1e4, fill 0x3e08⟩], [
  ⟨0, 1, fill 0x18901890189021b0434c13c80b622360⟩,
  ⟨0, 2, fill 0x1a6e1a6e1a6e21b05301508415620000⟩,
  ⟨0, 3, fill 0x208a00000000130c0000⟩,
  ⟨0, 4, fill 0x2360⟩,
  ⟨1, 2, fill 0xae70ae70ae721b0507a53010d63057a⟩,
  ⟨1, 3, fill 0x21190000000000000000⟩,
  ⟨1, 4, fill 0x2586⟩,
  ⟨2, 3, fill 0x1930000000000000000⟩,
  ⟨3, 4, fill 0xe7⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1268


namespace Levine.ChartWalshPrice.SignedPivot5_1268

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 1268 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1268
