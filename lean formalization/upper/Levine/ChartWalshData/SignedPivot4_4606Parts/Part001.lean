import Levine.ChartWalshData.SignedPivot4_4606Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_4606

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 4606 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_4606


namespace Levine.ChartWalshPrice.SignedPivot4_4606

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 4606 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_4606


namespace Levine.ChartWalshPrice.SignedPivot4_4606

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 5 0

def blocks := masks 8 5 [
  0xcf00cf00cf00cf00cf00cf00cf00cf00cf00cf00cf00cf00cf00ce006e00ad002d00ec00cb002b00a900c80068002800e600c600a600c50025006300c20022]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x52005200520052005200520052005200520052005200520052003100f100520052003a00910031005200310092005200520031009200f20052003100310091, fill 0x6c326c326c326c326c326c326c326c326c326c326c326c326c3254011a016c326c3218b2110154016c32540122326c326c325401223229326c32540154011101⟩,
  ⟨fill 0x840084008400840084008400840084008400840084008400840052005200310031008400240084004400f2008400840068005200a800c80031008400240084, fill 0x3c383c383c383c383c383c383c383c383c383c383c383c383c386c326c32540154013c3879383c38723829323c383c3874806c323a80318054013c3879383c38⟩,
  ⟨fill 0x68006800680068006800680068006800680068006800680068008400440084002400e8005200c00031002400a80068008400840084008400c80052005200c8, fill 0x74807480748074807480748074807480748074807480748074803c3872383c38793830c06c324e00540179383a8074803c383c383c383c3831806c326c323180⟩,
  ⟨fill 0xa800000000000000680000000000c000000000000000000000000000240000000000f2, fill 0x3a800000000000007480000000004e000000000000000000000000007938000000002932⟩], [
  ⟨0, 1, fill 0x5481548154815481548154815481548154815481548154815481161c0a14151c525c30c000004e0254810a142a805481171d169c285d301d52dc441644161114⟩,
  ⟨0, 2, fill 0x161d161d161d161d161d161d161d161d161d161d161d161d161d44160a1454815481301d11c01c4a511c4416291d165d548144162a8031c01101145c529c110a⟩,
  ⟨0, 3, fill 0xa0a000000000000000000000000580a0000000000000000000000004580000000001114⟩,
  ⟨1, 2, fill 0x441644164416441644164416441644164416441644164416441654812a8044164416109727415481441600002317441644165481225721570000548154813003⟩,
  ⟨1, 3, fill 0x290900000000000026160000000000000000000000000000000000004416000000003180⟩,
  ⟨2, 3, fill 0x2303000000000000301d0000000054810000000000000000000000000000000000002109⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4606


namespace Levine.ChartWalshPrice.SignedPivot4_4606

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 4606 5 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4606
