import Levine.ChartWalshData.SignedPivot5_3209Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_3209

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 3209 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3209


namespace Levine.ChartWalshPrice.SignedPivot5_3209

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 3209 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3209


namespace Levine.ChartWalshPrice.SignedPivot5_3209

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 2 0

def blocks := masks 9 2 [
  0x164011301010061,
  0xe80192]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x1310011006200f4, fill 0x2d01554167027f08⟩,
  ⟨fill 0xe20088007400e2, fill 0x6102798079086102⟩,
  ⟨fill 0x8801c201b10131, fill 0x798019422b012d01⟩,
  ⟨fill 0x140000000000180, fill 0x7924000000007e04⟩,
  ⟨fill 0x34000000000000, fill 0x7828000000000000⟩], [
  ⟨0, 1, fill 0x68dc09760b152715⟩,
  ⟨0, 2, fill 0x500249a849a84714⟩,
  ⟨0, 3, fill 0x10e0000000002412⟩,
  ⟨0, 4, fill 0x2174000000000000⟩,
  ⟨1, 2, fill 0x4175431645b8⟩,
  ⟨1, 3, fill 0x8e10000000023b8⟩,
  ⟨1, 4, fill 0x2174000000000000⟩,
  ⟨2, 3, fill 0x7aa⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3209


namespace Levine.ChartWalshPrice.SignedPivot5_3209

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 3209 2 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3209
