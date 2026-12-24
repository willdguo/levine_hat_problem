import Levine.ChartWalshData.SignedPivot4_4681Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_4681

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 4681 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_4681


namespace Levine.ChartWalshPrice.SignedPivot4_4681

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 4681 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_4681


namespace Levine.ChartWalshPrice.SignedPivot4_4681

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 3 0

def blocks := masks 8 3 [
  0xc800480047005200120041]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x3100310031003100e20074002400b2, fill 0x540154015401540159226d2879384d32⟩,
  ⟨fill 0xe200e200e2006a0088008800880024, fill 0x5922592259220ca25580558055807938⟩,
  ⟨fill 0x74007400f400fc007400e200b20088, fill 0x6d286d28472838a86d2859224d325580⟩,
  ⟨fill 0xc80000000000000000, fill 0x41840000000000000000⟩], [
  ⟨0, 1, fill 0x443c443c443c501c05681172055715c0⟩,
  ⟨0, 2, fill 0x503650365036441615c015c015c0115d⟩,
  ⟨1, 2, fill 0x548154815481149411620578115d0557⟩,
  ⟨1, 3, fill 0x40a10000000000000000⟩,
  ⟨2, 3, fill 0x40a10000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4681


namespace Levine.ChartWalshPrice.SignedPivot4_4681

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 4681 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4681
