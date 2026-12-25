import Levine.ChartWalshData.SignedPivot4_3838Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_3838

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 3838 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3838


namespace Levine.ChartWalshPrice.SignedPivot4_3838

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 3838 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3838


namespace Levine.ChartWalshPrice.SignedPivot4_3838

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 2 0

def blocks := masks 8 2 [
  0x9700f600d400c1]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0xe2004500710022, fill 0x3b22280950016602⟩,
  ⟨fill 0x8002200220034, fill 0x7f80660266027808⟩,
  ⟨fill 0x40000800080008, fill 0x5247f807f807f80⟩,
  ⟨fill 0x9000e000e0, fill 0x58105d445d44⟩,
  ⟨fill 0x340000, fill 0x78080000⟩], [
  ⟨0, 1, fill 0x5242ab400004a81⟩,
  ⟨0, 2, fill 0x7803a0450020908⟩,
  ⟨0, 3, fill 0x388600006181⟩,
  ⟨0, 4, fill 0x50020000⟩,
  ⟨1, 2, fill 0x36260354d010336⟩,
  ⟨1, 3, fill 0x688425886181⟩,
  ⟨1, 4, fill 0x4a810000⟩,
  ⟨2, 3, fill 0x48030c1a0000⟩,
  ⟨2, 4, fill 0x1b270000⟩,
  ⟨3, 4, fill 0x29920000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3838


namespace Levine.ChartWalshPrice.SignedPivot4_3838

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 3838 2 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3838
