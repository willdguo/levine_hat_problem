import Levine.ChartWalshData.SignedPivot4_490Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_490

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 490 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_490


namespace Levine.ChartWalshPrice.SignedPivot4_490

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 490 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_490


namespace Levine.ChartWalshPrice.SignedPivot4_490

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 5 0

def blocks := masks 8 5 [
  0x54004400340024001400f300e30033002300f100e100610031001100d400c400e300c300f300e300c300e300310021001100e100f100e100d100f100e1,
  0x28002800340034002400240024001400f400e400d4003400240024001400120012]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0xf100f100b100f100d10055007100f100d100f10092001200120032000200b9003900f1007100d100510051005500320012000200b20092001200b600a400a4, fill 0x666166616561666166512e295661666166516661566266626662665266661ae12ae1666156616651565156512e296652666266665652566266622e2a48484848⟩,
  ⟨fill 0xa40052001200c800c800c800a400a40084008400a400a400e4008400a40092001200c800c800c800c800c800c800c800c800c800c800c800c800c800c800c8, fill 0x4848656266624c804c804c804848484848784878484848484b4848784848566266624c804c804c804c804c804c804c804c804c804c804c804c804c804c804c80⟩,
  ⟨fill 0xc80088008800a400a400b400c800c800c800c800c800c8008800c800c800e800e800a4002400a400a4002400b40084008400a400a400a400a400b400e10012, fill 0x4c804f804f8048484848484c4c804c804c804c804c804c804f804c804c804cb04cb048487848484848487848484c487848784848484848484848484c66656662⟩], [
  ⟨0, 1, fill 0x4c800780078048484848480c4c804c804c804c804c804c8007804c804c8004b004b048484848484848484848480c481c48284848484848484848480c44434443⟩,
  ⟨0, 2, fill 0x4848053e063a4c804c804c8048484848481e482a484848480348481c4848046204624c804c804c804c804c804c804c804c804c804c804c804c804c804c804c80⟩,
  ⟨1, 2, fill 0x4443063d0539444344430c0b44434443441544214443444306524417444300e100e1444344434443444344430c0b4417442344434443444344430c0b48484848⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_490


namespace Levine.ChartWalshPrice.SignedPivot4_490

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 490 5 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_490
