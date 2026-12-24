import Levine.ChartWalshData.SignedPivot5_3846Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_3846

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 3846 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3846


namespace Levine.ChartWalshPrice.SignedPivot5_3846

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 3846 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3846


namespace Levine.ChartWalshPrice.SignedPivot5_3846

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 2 0

def blocks := masks 9 2 [
  0x32003200320032,
  0xb90089]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x34003400340034, fill 0x7828782878287828⟩,
  ⟨fill 0x148014801b101b1, fill 0x2a802a802c012c01⟩,
  ⟨fill 0x1e201e201e20022, fill 0x1a221a221a226622⟩,
  ⟨fill 0x880000, fill 0x56800000⟩], [
  ⟨0, 1, fill 0xf220f220da025a2⟩,
  ⟨0, 2, fill 0x2a802a802a802d81⟩,
  ⟨0, 3, fill 0x7030000⟩,
  ⟨1, 2, fill 0x2828282828282828⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3846


namespace Levine.ChartWalshPrice.SignedPivot5_3846

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 3846 2 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3846
