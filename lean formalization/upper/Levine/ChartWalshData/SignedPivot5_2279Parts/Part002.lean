import Levine.ChartWalshData.SignedPivot5_2279Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_2279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 2279 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2279


namespace Levine.ChartWalshPrice.SignedPivot5_2279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 2279 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2279


namespace Levine.ChartWalshPrice.SignedPivot5_2279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 4 0

def blocks := masks 9 4 [
  0x136013601360136013600c20012003201020122011100c200c2019201b200c2,
  0x12a012a00ca003a002a01f40124010400340014003401f501f4004401540114,
  0x480158015800480048]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x39003900f101fa003900c800c800c800c800d5013201100110011101920130, fill 0x2a812a8150014ca22a817a807a807a807a802829362250145014054132425044⟩,
  ⟨fill 0x1fa01fa01fa00ec0132011001320012002400c800c800240024019200d80192, fill 0x4ca24ca24ca202a8362250143622666278287a807a807828782832427a843242⟩,
  ⟨fill 0xec00ec015801e800ec01b20024010401320116002401b201b2004c004c00c8, fill 0x2a802a82ea42ac002a832127828286836224e0a78283212321206c806c87a80⟩,
  ⟨fill 0x240000000000000000000000000000000000000000018800000000, fill 0x782800000000000000000000000000000000000000002ba000000000⟩], [
  ⟨0, 1, fill 0x2bc02bc00000ac402bc125b1879283c12370a0a183d30533053067c02e95280⟩,
  ⟨0, 2, fill 0x8b608b6500202bc2236501412732236183d2a801a857088708803541284125b⟩,
  ⟨1, 2, fill 0xa850a85607908b622c152801ac02a801a81280d12375015501424741273505d⟩,
  ⟨1, 3, fill 0x20b40000000000000000000000000000000000000000000000000000⟩,
  ⟨2, 3, fill 0x10f10000000000000000000000000000000000000000210300000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2279


namespace Levine.ChartWalshPrice.SignedPivot5_2279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 2279 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2279
