import Levine.ChartWalshData.SignedPivot4_5037Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_5037

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 5037 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_5037


namespace Levine.ChartWalshPrice.SignedPivot4_5037

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 5037 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_5037


namespace Levine.ChartWalshPrice.SignedPivot4_5037

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 3 0

def blocks := masks 8 3 [
  0x4f00e900670066]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x71007100710071007100c200210071, fill 0x5e015e015e015e015e01782254115e01⟩,
  ⟨fill 0xc200c200c200c200c200d400c200c2, fill 0x78227822782278227822662878227822⟩,
  ⟨fill 0xd400d400d400d400d4009100d400d4, fill 0x66286628662866286628410166286628⟩,
  ⟨fill 0xa000000000, fill 0x150400000000⟩], [
  ⟨0, 1, fill 0x43bc43bc43bc43bc42a8548145e843a8⟩,
  ⟨0, 2, fill 0x49b649b649b649b648a241f451e249a2⟩,
  ⟨0, 3, fill 0x54900000000⟩,
  ⟨1, 2, fill 0x4a814a814a814a814a8141f454814a81⟩,
  ⟨1, 3, fill 0x114300000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5037


namespace Levine.ChartWalshPrice.SignedPivot4_5037

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 5037 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5037
