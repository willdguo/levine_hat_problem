import Levine.ChartWalshData.SignedPivot4_1094Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_1094

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 1094 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1094


namespace Levine.ChartWalshPrice.SignedPivot4_1094

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 1094 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1094


namespace Levine.ChartWalshPrice.SignedPivot4_1094

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 2 0

def blocks := masks 8 2 [
  0xe40026,
  0x1b]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xf100f100b200b2, fill 0x7a017a014c224c22⟩,
  ⟨fill 0xb200b200240024, fill 0x4c224c2278287828⟩,
  ⟨fill 0xc000c000a00080, fill 0x2f002f002a402a10⟩,
  ⟨fill 0xc000c0, fill 0x2f002f00⟩], [
  ⟨0, 1, fill 0xf080f082d002d00⟩,
  ⟨0, 2, fill 0x4cd24cd228282828⟩,
  ⟨1, 2, fill 0x4a814a810a200a20⟩,
  ⟨1, 3, fill 0x6420612⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1094


namespace Levine.ChartWalshPrice.SignedPivot4_1094

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 1094 2 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1094
