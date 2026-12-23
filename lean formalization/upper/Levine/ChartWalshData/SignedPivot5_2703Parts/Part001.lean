import Levine.ChartWalshData.SignedPivot5_2703Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot5_2703

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 4 0

def blocks := masks 9 4 [
  0x1dc01dc01dc01dc01dc01dc01dc01da0018007501a3005301a101e1003101a1,
  0x19201920042]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x72007200720072007200720072017201b9003200310088017201e401c400a4, fill 0x6022602260226022602260226022312252816632550156803122063806685128⟩,
  ⟨fill 0xa400a400a400a400a400a400a4011000fa008800a4001200a4007200720172, fill 0x5128512851285128512851285128510436a25680512866625128602260223122⟩,
  ⟨fill 0x180018001800180018001800180018001800180007201800180015001700180, fill 0x7800780078007800780078007800780078007800602278007800571457447800⟩,
  ⟨fill 0x18000000000018001800000, fill 0x780000000000780078000000⟩], [
  ⟨0, 1, fill 0x7800780078007800780078007800780078007800000078007800000000007800⟩,
  ⟨0, 2, fill 0x50285028502850285028502850285154318252c5780063065028000000003033⟩,
  ⟨0, 3, fill 0x618000000000003700670000⟩,
  ⟨1, 2, fill 0x60f660f660f660f660f660f660f6318250856347000052843063780078005028⟩,
  ⟨1, 3, fill 0x1e300000000502850280000⟩,
  ⟨2, 3, fill 0x502800000000601960490000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2703


namespace Levine.ChartWalshPrice.SignedPivot5_2703

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 2703 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2703


namespace Levine.ChartWalshPrice.SignedPivot5_2703

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 16) && (lane 9 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2703


namespace Levine.ChartWalshPrice.SignedPivot5_2703

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 5 2703 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns5 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2703
