import Levine.ChartWalshData.SignedPivot4_964Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_964

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 964 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_964


namespace Levine.ChartWalshPrice.SignedPivot4_964

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 964 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_964


namespace Levine.ChartWalshPrice.SignedPivot4_964

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0x2d002d002d002d002d001d006c00580038006500150054001400c3002200c1]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x920092009200920092005a00f100f100f10092003600f10055007100d10012, fill 0x4e424e424e424e424e421ac27e017e017e014e421e4a7e012e0956217e516662⟩,
  ⟨fill 0xf100f100f100f100f100f100920052005a003100f100520036002400840024, fill 0x7e017e017e017e017e017e014e4265421ac255017e0165421e4a782850587828⟩,
  ⟨fill 0xe800e800e800e800e800d800e000d000d8000800b400d000c8009200c800c8, fill 0x54d054d054d054d054d054842b502b0454847f80500c2b0454804e4254805480⟩,
  ⟨fill 0xe00000000000b4000000b20000, fill 0x2b5000000000500c00004e120000⟩], [
  ⟨0, 1, fill 0x1458145814581458145814842270232414940540500c23ac048c4a8217125481⟩,
  ⟨0, 2, fill 0x17091709170917091709170906c225a2138a0611530125a2140a49a8140a5029⟩,
  ⟨0, 3, fill 0x78000000000140a000014580000⟩,
  ⟨1, 2, fill 0x7420742074207420742138a26a126a117090512138a26a1140543a114114423⟩,
  ⟨1, 3, fill 0x540000000001089000003510000⟩,
  ⟨2, 3, fill 0x30300000000140a000014110000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_964


namespace Levine.ChartWalshPrice.SignedPivot4_964

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 964 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_964
