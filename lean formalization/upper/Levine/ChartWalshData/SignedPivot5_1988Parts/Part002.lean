import Levine.ChartWalshData.SignedPivot5_1988Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_1988

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 1988 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1988


namespace Levine.ChartWalshPrice.SignedPivot5_1988

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 1988 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1988


namespace Levine.ChartWalshPrice.SignedPivot5_1988

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 1 0

def blocks := masks 9 1 [
  0xc20162,
  0x179]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x3101a4, fill 0x55014808⟩,
  ⟨fill 0xc40131, fill 0x61487d01⟩,
  ⟨fill 0x10801f2, fill 0x57805702⟩,
  ⟨fill 0x1920080, fill 0x56421820⟩], [
  ⟨0, 1, fill 0x44725942⟩,
  ⟨0, 2, fill 0x4965⟩,
  ⟨0, 3, fill 0x41585815⟩,
  ⟨1, 2, fill 0x6015028⟩,
  ⟨1, 3, fill 0x43a05942⟩,
  ⟨2, 3, fill 0x194d⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1988


namespace Levine.ChartWalshPrice.SignedPivot5_1988

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 1988 1 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1988
