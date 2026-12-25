import Levine.ChartWalshData.SignedPivot4_4718Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_4718

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 4718 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_4718


namespace Levine.ChartWalshPrice.SignedPivot4_4718

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 4718 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_4718


namespace Levine.ChartWalshPrice.SignedPivot4_4718

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 3 0

def blocks := masks 8 3 [
  0x4e004e004e00190084003200a10086,
  0x38]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x310031003100e20031003100e200aa, fill 0x54015401540135225401540135225ca2⟩,
  ⟨fill 0xe200e200e200fc007200b400b40058, fill 0x35223522352254a871323d283d286994⟩,
  ⟨fill 0xf400f400f400d8004800b0004800b4, fill 0x2b282b282b282d906980455069803d28⟩,
  ⟨fill 0x4800480048000000b4000000a00000, fill 0x69806980698000003d28000045440000⟩], [
  ⟨0, 1, fill 0x7d54740471000000968⟩,
  ⟨0, 2, fill 0x44824482448206ad5342158e47140984⟩,
  ⟨0, 3, fill 0x41210000⟩,
  ⟨1, 2, fill 0xd550d550d5507675a005481000008a2⟩,
  ⟨1, 3, fill 0x9680968096800000e81000008a20000⟩,
  ⟨2, 3, fill 0x4175417541750000000000000f090000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4718


namespace Levine.ChartWalshPrice.SignedPivot4_4718

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 4718 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4718
