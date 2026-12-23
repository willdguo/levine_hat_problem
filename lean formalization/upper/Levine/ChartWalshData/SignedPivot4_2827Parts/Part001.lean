import Levine.ChartWalshData.SignedPivot4_2827Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_2827

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 2827 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2827


namespace Levine.ChartWalshPrice.SignedPivot4_2827

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 2827 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2827


namespace Levine.ChartWalshPrice.SignedPivot4_2827

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 1 0

def blocks := masks 8 1 [
  0xaf]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xe200b9, fill 0x73023e81⟩,
  ⟨fill 0xf400ea, fill 0x6d080c82⟩,
  ⟨fill 0xc000fc, fill 0x15041288⟩,
  ⟨fill 0xc8, fill 0x6a84⟩], [
  ⟨0, 1, fill 0x15950000⟩,
  ⟨0, 2, fill 0x25e90c74⟩,
  ⟨0, 3, fill 0x140a⟩,
  ⟨1, 2, fill 0x31e306c1⟩,
  ⟨1, 3, fill 0x6c1⟩,
  ⟨2, 3, fill 0x18c1⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2827


namespace Levine.ChartWalshPrice.SignedPivot4_2827

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 2827 1 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2827
