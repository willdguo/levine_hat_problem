import Levine.ChartWalshData.SignedPivot4_2570Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2570

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 2570 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2570


namespace Levine.ChartWalshPrice.SignedPivot4_2570

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 2570 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2570


namespace Levine.ChartWalshPrice.SignedPivot4_2570

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0xaf008e009d00fb00c8008400540032]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x71007100710071007100710071007100bc00a200bc00bc0079007100710071, fill 0x5001500150015001500150015001500116887702168816882f81500150015001⟩,
  ⟨fill 0xa200a200a200a200a200a200a200a2006800b40058004800bc002200a200b4, fill 0x770277027702770277027702770277027ac069087a907a841688662277026908⟩,
  ⟨fill 0xb400b400b400b400b400b400b400b400880088008800880048000800080008, fill 0x690869086908690869086908690869086ea06ea06ea06ea07a847f807f807f80⟩,
  ⟨fill 0x8000800080008000800080008000800000000000000000000000b400b40080, fill 0x1120112011201120112011201120112000000000000000000000690869081120⟩,
  ⟨fill 0x800000, fill 0x11200000⟩], [
  ⟨0, 1, fill 0x502850285028502850285028502850280cb42a200ce40cf018d4528850285186⟩,
  ⟨0, 2, fill 0x51d651d651d651d651d651d651d651d618c1295c18911885148a035e00005028⟩,
  ⟨0, 3, fill 0x51d651d651d651d651d651d651d651d60000000000000000000051d651925186⟩,
  ⟨0, 4, fill 0x51920000⟩,
  ⟨1, 2, fill 0x41754175417541754175417541754175149f235614cf14db0ca1115d00004125⟩,
  ⟨1, 3, fill 0x715c715c715c715c715c715c715c715c0000000000000000000043d541315186⟩,
  ⟨1, 4, fill 0x53100000⟩,
  ⟨2, 3, fill 0x31d731d731d731d731d731d731d731d70000000000000000000012030000110d⟩,
  ⟨2, 4, fill 0xa0a0000⟩,
  ⟨3, 4, fill 0x19910000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2570


namespace Levine.ChartWalshPrice.SignedPivot4_2570

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 2570 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2570
