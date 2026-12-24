import Levine.ChartWalshData.SignedPivot4_3250Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_3250

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 3250 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3250


namespace Levine.ChartWalshPrice.SignedPivot4_3250

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 3250 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3250


namespace Levine.ChartWalshPrice.SignedPivot4_3250

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 5 0

def blocks := masks 8 5 [
  0xdc00dc00dc00dc00dc00dc00dc00dc00dc00dc00dc00dc00dc00cc001c005a001a00d800180067003700660036001600a3002300a200620022001200a10081]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x510051005100510051005100510051005100510051005100510011005900510059005100590051001100110031008100310031001100110011008100e20024, fill 0x534153415341534153415341534153415341534153415341534155412cc153412cc153412cc153415541554155214d51552155215541554155414d5178027818⟩,
  ⟨fill 0xe200e200e200e200e200e200e200e200e200e200e200e200e200e200e200f400fc00e200e200a200e200a200e2007200480094004800f40094002400480048, fill 0x78027802780278027802780278027802780278027802780278027802780266081988780278027e0278027e027802601279806068798066086068781879807980⟩,
  ⟨fill 0xf400f400f400f400f400f400f400f400f400f400f400f400f400c000d800e200d800c000fc0060009400600094004800a0004800a000600048004800a00081, fill 0x66086608660866086608660866086608660866086608660866081e046190780261901e0419880660606806606068798018647980186406607980798018644d51⟩,
  ⟨fill 0x310000, fill 0x55210000⟩], [
  ⟨0, 1, fill 0x620c620c620c620c620c620c620c620c620c620c620c620c620c1c146090709621901a0418980660605806606038618018366180185606606180198000000917⟩,
  ⟨0, 2, fill 0x7096709670967096709670967096709670967096709670967096588a68066218098c588a381216967096169670966012198060281980468a6048181a30281980⟩,
  ⟨0, 3, fill 0x18340000⟩,
  ⟨1, 2, fill 0x52115211521152115211521152115211521152115211521152115409288d520528875219288512555045145550254119112141231141444141430917210b181e⟩,
  ⟨2, 3, fill 0x19800000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3250


namespace Levine.ChartWalshPrice.SignedPivot4_3250

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 3250 5 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3250
