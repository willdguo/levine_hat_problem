import Levine.ChartWalshData.SignedPivot5_3571Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_3571

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 3571 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3571


namespace Levine.ChartWalshPrice.SignedPivot5_3571

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 3571 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3571


namespace Levine.ChartWalshPrice.SignedPivot5_3571

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 2 0

def blocks := masks 9 2 [
  0x65007200d10091,
  0x1440044]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x151015100220102, fill 0x1041104166222242⟩,
  ⟨fill 0x88005401d10008, fill 0x558079483a417f80⟩,
  ⟨fill 0x1600088019400d4, fill 0x4544558016485348⟩,
  ⟨fill 0x5400c200000000, fill 0x79484d4200000000⟩], [
  ⟨0, 1, fill 0x114a10f6064c036c⟩,
  ⟨0, 2, fill 0x114a115822552381⟩,
  ⟨0, 3, fill 0x10f6115800000000⟩,
  ⟨1, 2, fill 0x114a112727022277⟩,
  ⟨1, 3, fill 0x113501d100000000⟩,
  ⟨2, 3, fill 0x1c3115800000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3571


namespace Levine.ChartWalshPrice.SignedPivot5_3571

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 3571 2 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3571
