import Levine.ChartWalshData.SignedPivot4_2093Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_2093

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 2093 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2093


namespace Levine.ChartWalshPrice.SignedPivot4_2093

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 2093 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2093


namespace Levine.ChartWalshPrice.SignedPivot4_2093

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0xaf007f001f0077009600a30092003200710021]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x7100710071007100710071007100710071007100b1007100b1007100e20082, fill 0x54015401540154015401540154015401540154015f2154015f2154016d026c42⟩,
  ⟨fill 0xe200e200e200e200e200e200ea00ea00ea002200e200f400f400f400340094, fill 0x6d026d026d026d026d026d0212821282128266226d0273087308730878287248⟩,
  ⟨fill 0xf400f400f400f400f400f400fc00f400f400080034000800e200e200710008, fill 0x7308730873087308730873080c88730873087f8078287f806d026d0254017f80⟩,
  ⟨fill 0x680048005800f4000000820000000000000000, fill 0x7ec07e847e90730800006c420000000000000000⟩], [
  ⟨0, 1, fill 0x51fc51fc51fc51fc51fc51fc14e0520c5238528c2828459425c645a6548126a1⟩,
  ⟨0, 2, fill 0x45f645f645f645f645f645f614e016041630035629d6093e23dc51ac588c2268⟩,
  ⟨0, 3, fill 0x140a0000000045d0000058a00000000000000000⟩,
  ⟨1, 2, fill 0x54815481548154815481548114e050a4509011510965000007d554814c862443⟩,
  ⟨1, 3, fill 0x10890000000045d0000054810000000000000000⟩,
  ⟨2, 3, fill 0x483048304830000000000000000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2093


namespace Levine.ChartWalshPrice.SignedPivot4_2093

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 2093 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2093
