import Levine.ChartWalshData.SignedPivot4_2036Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_2036

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 2036 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2036


namespace Levine.ChartWalshPrice.SignedPivot4_2036

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 2036 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2036


namespace Levine.ChartWalshPrice.SignedPivot4_2036

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 1 0

def blocks := masks 8 1 [
  0xc5]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xd100e2, fill 0x70014302⟩,
  ⟨fill 0xe20071, fill 0x43025421⟩,
  ⟨fill 0xf40008, fill 0x5d087f80⟩,
  ⟨fill 0x80054, fill 0x7f807928⟩], [
  ⟨0, 1, fill 0x51c80000⟩,
  ⟨0, 2, fill 0x61b44141⟩,
  ⟨0, 3, fill 0x4141⟩,
  ⟨1, 2, fill 0x5280417c⟩,
  ⟨1, 3, fill 0x4580⟩,
  ⟨2, 3, fill 0x22770536⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2036


namespace Levine.ChartWalshPrice.SignedPivot4_2036

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 2036 1 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2036
