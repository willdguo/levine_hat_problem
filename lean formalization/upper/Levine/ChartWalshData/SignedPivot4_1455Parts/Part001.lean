import Levine.ChartWalshData.SignedPivot4_1455Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_1455

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 1455 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1455


namespace Levine.ChartWalshPrice.SignedPivot4_1455

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 1455 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1455


namespace Levine.ChartWalshPrice.SignedPivot4_1455

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 2 0

def blocks := masks 8 2 [
  0x4500c300f5,
  0x6a]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x310092005100b9, fill 0x550142425c410ea1⟩,
  ⟨fill 0xf2005100c400fa, fill 0x4b025c4155483482⟩,
  ⟨fill 0xa4000800080090, fill 0x5c087f807f802424⟩], [
  ⟨0, 1, fill 0x4cf846a00da02434⟩,
  ⟨0, 2, fill 0x49824479057a2492⟩,
  ⟨1, 2, fill 0x45f142520c7304a9⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1455


namespace Levine.ChartWalshPrice.SignedPivot4_1455

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 1455 2 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1455
