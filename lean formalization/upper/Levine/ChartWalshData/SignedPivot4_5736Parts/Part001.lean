import Levine.ChartWalshData.SignedPivot4_5736Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_5736

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 5 0

def blocks := masks 8 5 [
  0xd600d600d600d600d600d600d600d6001200b10061001200e200c30093003300d300a200b200a200f2001100510071006100f100c100a100c100b100a10071,
  0x38001800c500a500250005007400640054002400d200c200b200a20092007200720022002200220022]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x910091009100910091009100910091000400d0007200040019009100710021004500450091000800910004001100910004000400c200b40008000800080088, fill 0x1441144114411441144114411441144178785070727278782ac11441414150313c493c4914417f8014417878554114417878787836023c087f807f807f803e80⟩,
  ⟨fill 0xc000c000c000c000c000c000c000c000e800a00004007200bc00c00008008800c000e8001200a000080091002000d000e8006800d0003100c0001100400091, fill 0x506450645064506450645064506450642a80446478787272438850647f803e8050642a80667244647f801441056450702a806b80507050255064554111641441⟩,
  ⟨fill 0xb000b000b000b000b000b000b000b0007200e000e800e8002200e00040001200b0007600700022005000e000d000e000720090005100b00091004000910062, fill 0x44704470447044704470447044704470727255002a802a80630255001164667244700a0a14146302117055005070550072724114442544701441116414417266⟩,
  ⟨fill 0xc000000000000000b400000000000000000000000000e000e0000000d000000000, fill 0x50640000000000003c08000000000000000000000000550055000000507000000000⟩], [
  ⟨0, 1, fill 0x5700570057005700570057005700570221355002a802a80231255001154122805700a0a14144d101150550010f0550022174114142014201441000014411242⟩,
  ⟨0, 2, fill 0x116411641164116411641164116411642a804424281d221303985054519002c411642a800552600c158e144101e450522a8049811420142050564410115c1441⟩,
  ⟨0, 3, fill 0x10d80000000000006512000000000000000000000000141114110000000000000000⟩,
  ⟨1, 2, fill 0x14411441144114411441144114411441281950302217281922911441414100001441280d144145981441504c11411441281d481855005500548204e015881690⟩,
  ⟨1, 3, fill 0x12280000000000004c8200000000000000000000000050035018000001e400000000⟩,
  ⟨2, 3, fill 0x2910000000000002594000000000000000000000000441244090000414100000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5736


namespace Levine.ChartWalshPrice.SignedPivot4_5736

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 5736 5 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5736


namespace Levine.ChartWalshPrice.SignedPivot4_5736

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 32) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5736


namespace Levine.ChartWalshPrice.SignedPivot4_5736

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 5736 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5736
