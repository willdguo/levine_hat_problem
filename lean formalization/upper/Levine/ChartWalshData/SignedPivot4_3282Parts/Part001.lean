import Levine.ChartWalshData.SignedPivot4_3282Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_3282

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 5 0

def blocks := masks 8 5 [
  0xdc00dc00dc009c004c002c00da00ca001a00d900b900690039002900d800980068003800f700b700a700f600b600a60016001300c200120081007100610021]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x5100510051005900110011005100110059001100fc00f400aa00aa0051005900110059001100110031005100310011008100110011008100720008000800c2, fill 0x5341534153412cc155415541534155412cc15541698816087182718253412cc155412cc15541554155215341552155413d51554155413d5160127f807f800862⟩,
  ⟨fill 0xf400f400f400aa00a200aa00a200f400fc00c000110051001100fc00c000aa00f400aa000800c200c2000800c200c20072002400f400240024001100510094, fill 0x16081608160871820e0271820e02160869886e0455415341554169886e047182160871827f80086208627f800862086260127818160878187818554153411068⟩,
  ⟨fill 0xc000c000c0009000f4008000c000a200aa004800c8006000800059004800900060008000600048004800600048004800480072000800480048006000600048, fill 0x6e046e046e046810160868046e040e02718279801184066068042cc17980681006606804066079807980066079807980798060127f8079807980066006607980⟩,
  ⟨fill 0x800068004800c00080000000000000006800680000000000000000000000a000a0000000a000a00000008000c000000081000000000031, fill 0x680479e079806e04680400000000000079e079e00000000000000000000068646864000068646864000068046e0400003d51000000005521⟩], [
  ⟨0, 1, fill 0x4694469446946818168860600c9046944114498211a40660606018b44982681006606824066008b008c8066008d008a861800896078049822094066006601834⟩,
  ⟨0, 2, fill 0x168816881688608e469461224512168829184c06513112c1493009bc4a066086168860b207804844483c07804824485c6012501c000048182115055103491108⟩,
  ⟨0, 3, fill 0x4a040000609a00000000000008450000000000000000000000004132414a00004152412a0000588a1688000041140000000001e0⟩,
  ⟨1, 2, fill 0x521152115211288d1c14492000001c000000451141b81688613201e04311288514c128b105450061000003450000006121157804091709172802078007800917⟩,
  ⟨1, 3, fill 0x855000048030000000000000000000010430000000000000000000000000000000000000000000070921c80000008960000000001e0⟩,
  ⟨2, 3, fill 0x4803000043130000289900000000000000000000000000000000000000004132412b00004133412a0000281800000000481c000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3282


namespace Levine.ChartWalshPrice.SignedPivot4_3282

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 3282 5 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3282


namespace Levine.ChartWalshPrice.SignedPivot4_3282

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 32) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3282


namespace Levine.ChartWalshPrice.SignedPivot4_3282

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 3282 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3282
