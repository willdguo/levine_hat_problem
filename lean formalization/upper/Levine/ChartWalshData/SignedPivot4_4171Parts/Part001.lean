import Levine.ChartWalshData.SignedPivot4_4171Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_4171

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 4171 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_4171


namespace Levine.ChartWalshPrice.SignedPivot4_4171

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 4171 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_4171


namespace Levine.ChartWalshPrice.SignedPivot4_4171

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 2 0

def blocks := masks 8 2 [
  0xca00ca00a400f2]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x31003100f10031, fill 0x5401540142015401⟩,
  ⟨fill 0x5c005c00420094, fill 0x5a805a864226c28⟩,
  ⟨fill 0x420042000800c8, fill 0x642264227f806980⟩,
  ⟨fill 0x68006800e000a0, fill 0x7c847c8417401504⟩], [
  ⟨0, 1, fill 0x5202520246945a16⟩,
  ⟨0, 2, fill 0x47404e1c⟩,
  ⟨0, 3, fill 0x439e0000⟩,
  ⟨1, 2, fill 0x4694469447404710⟩,
  ⟨1, 3, fill 0x1420142045811391⟩,
  ⟨2, 3, fill 0x6a906a9061f0000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4171


namespace Levine.ChartWalshPrice.SignedPivot4_4171

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 4171 2 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4171
