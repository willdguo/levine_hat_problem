import Levine.ChartWalshData.SignedPivot4_233Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 233 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_233


namespace Levine.ChartWalshPrice.SignedPivot4_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 233 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_233


namespace Levine.ChartWalshPrice.SignedPivot4_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 5 0

def blocks := masks 8 5 [
  0xcc00ac004c002c001c00a9005900490029001900d600a60046003600260045004300410021003600c600c60045004500c500730073,
  0xca00aa005a00d900b900a900450035]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xb100b100b100b100b1003100b100b100f900f9001200d2001200d2009a00b100b100b100b1009100120071001200d2003100f100f100920092001200710091, fill 0x1c411c411c411c411c4155411c411c4160c160c166622c6266622c6250e21c411c411c411c411c516662564166622c6255411f411f412f622f62666256411c51⟩,
  ⟨fill 0xd200d200d200d200d200d20012001200d2009a00e400240024006c002400d200d200d200d200f2007100240024000400520092009200f100f1007100880088, fill 0x2c622c622c622c622c622c62666266622c6250e232687868786804e878682c622c622c622c622c72564178687868787865622f622f621f411f41564136803680⟩,
  ⟨fill 0x24002400240024002400a4002400e40068006c007100b1007100b100b100c800480088004800480088008800880048002400a400a400e400e400a4001200f2, fill 0x786878687868786878683168786832687c9004e856411c4156411c411c4135807c8036807c807c803680368036807c8078683168316832683268316866622c72⟩,
  ⟨fill 0x580000000000000068005800000000000000000000000000000000000000000000000000000000000000000000, fill 0x7c840000000000007c907c8400000000000000000000000000000000000000000000000000000000000000000000⟩], [
  ⟨0, 1, fill 0x10e810e810e810e810e80168087810e8249820a01441144112c10bc00bc0348034803480348034803288328232801f8110e810e810e810e810e810e8224a241e⟩,
  ⟨0, 2, fill 0x4e204e204e204e204e204e204e204e22442042610e810e810e810700b6c2442244224422442241a1249304830291b2801620272026611c511d512d132883480⟩,
  ⟨0, 3, fill 0x4c80000000000001089000000000000000000000000000000000000000000000000000000000000000000000000⟩,
  ⟨1, 2, fill 0x1441144114411441144105c10cd1144120c1000004e204e202620b72046414411441144114411419224a124322230f2211c112d112c50166017602721249141d⟩,
  ⟨1, 3, fill 0x20c10000000000000000048300000000000000000000000000000000000000000000000000000000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_233


namespace Levine.ChartWalshPrice.SignedPivot4_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 233 5 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_233
