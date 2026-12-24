import Levine.ChartWalshData.SignedPivot5_1007Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_1007

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 1007 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1007


namespace Levine.ChartWalshPrice.SignedPivot5_1007

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 1007 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1007


namespace Levine.ChartWalshPrice.SignedPivot5_1007

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 4 0

def blocks := masks 9 4 [
  0x1cb01cb01cb019300e500b500e500e400c40094014701470147011700570033,
  0x1fd01eb01bb00fb01ea00fa00fa0179015901290109003900e5,
  0x1d8]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x71007100710071003100b1013901d2003101b900710079019a0092009a0051, fill 0x54015401540154015541792168c10942554144a154012b8177824a0235825411⟩,
  ⟨fill 0x1a401a401a401a401d200d001d201e401d2009a0018001800710079013901d2, fill 0x160816081608160809422d2409421748094235827f847f8454012b8168c10942⟩,
  ⟨fill 0x14001400140019a00c00108011800c0011801d801a401ac01a401ac00800070, fill 0x43404340434077822d203d803d842d203d8410a416086988160869882c600154⟩,
  ⟨fill 0xc000c000c001c800000000000000000000000001c001c001c80000000000c0, fill 0x2d202d202d2010a00000000000000000000000006f206f2010a0000000002d20⟩], [
  ⟨0, 1, fill 0x46a046a046a052720db015c009940db10d3c10ac0308444816c848a8246404b4⟩,
  ⟨0, 2, fill 0x3aa03aa03aa02ac0942057409420549094214d24634436454c10aa120cd0000⟩,
  ⟨0, 3, fill 0x15c015c015c014d2000000000000000000000000155405c40641000000000000⟩,
  ⟨1, 2, fill 0x41a341a341a340a50549116908f90942054904a94740000046524a2624960919⟩,
  ⟨1, 3, fill 0x15c015c015c014d20000000000000000000000000641000014d2000000000549⟩,
  ⟨2, 3, fill 0x131503851293000000000942⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1007


namespace Levine.ChartWalshPrice.SignedPivot5_1007

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 1007 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1007
