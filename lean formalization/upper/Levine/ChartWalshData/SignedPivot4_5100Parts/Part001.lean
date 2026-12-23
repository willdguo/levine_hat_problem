import Levine.ChartWalshData.SignedPivot4_5100Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_5100

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 5100 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_5100


namespace Levine.ChartWalshPrice.SignedPivot4_5100

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 5100 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_5100


namespace Levine.ChartWalshPrice.SignedPivot4_5100

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 2 0

def blocks := masks 8 2 [
  0xaa00aa00a300a2]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0xf100f1002100f1, fill 0x1e011e0154111e01⟩,
  ⟨fill 0x3c003c00440044, fill 0x6a806a872387238⟩,
  ⟨fill 0x68006800a80082, fill 0x748474843e802622⟩], [
  ⟨0, 1, fill 0x1496149616c00662⟩,
  ⟨0, 2, fill 0x6c806c8125e1268⟩,
  ⟨1, 2, fill 0x16411641141716c1⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5100


namespace Levine.ChartWalshPrice.SignedPivot4_5100

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 5100 2 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5100
