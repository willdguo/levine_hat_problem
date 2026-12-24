import Levine.ChartWalshData.SignedPivot4_3721Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_3721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 3721 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3721


namespace Levine.ChartWalshPrice.SignedPivot4_3721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 3721 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3721


namespace Levine.ChartWalshPrice.SignedPivot4_3721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0x7900790079007900790079006900c800a80098007800c600c4003400c200d2,
  0xf9]

def casesByBlock : System 6 :=
  ⟨![
  ⟨fill 0x6200620062006200620062006200d1005100d1005100d100d1009600d1007c, fill 0x6302630263026302630263026302784150417841504178417841360a78410288⟩,
  ⟨fill 0xb400b400b400b400b400b400f4002200a20022006200a2002200c800c80099, fill 0x500850085008500850085008550866024e02660263024e0266025280528002c1⟩,
  ⟨fill 0x110011001100110011001100c800c000a000c8006000c800c8009400a200a2, fill 0x55415541554155415541554152802d0028645280056452805280506c4e024e02⟩,
  ⟨fill 0xc800c800c800c800c800c80000000000c8000000c8000000000000000000e8, fill 0x52805280528052805280528000000000528000005280000000000000000052e4⟩,
  ⟨fill 0x78, fill 0x7af0⟩,
  ⟨fill 0xc0, fill 0x2d00⟩], [
  ⟨0, 1, fill 0x52802d0052805280528052805280500d4b020000⟩,
  ⟨0, 2, fill 0x528052805280528052805280511c64020000621a00004b0a630a528052800000⟩,
  ⟨0, 3, fill 0x51055105510551055105510500000000425c0000425c00000000000000000000⟩,
  ⟨0, 5, fill 0x282⟩,
  ⟨1, 2, fill 0x5002500250025002500250024317688900007011000059017101120b59090000⟩,
  ⟨1, 3, fill 0x5002500250025002500250020000000058140000510400000000000000000000⟩,
  ⟨1, 5, fill 0xc8⟩,
  ⟨2, 3, fill 0x130c130c130c130c130c130c0000000008430000015300000000000000000000⟩,
  ⟨2, 4, fill 0x2d00⟩,
  ⟨2, 5, fill 0x2a1d⟩,
  ⟨3, 5, fill 0x61⟩,
  ⟨4, 5, fill 0xc24⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3721


namespace Levine.ChartWalshPrice.SignedPivot4_3721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 3721 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3721
