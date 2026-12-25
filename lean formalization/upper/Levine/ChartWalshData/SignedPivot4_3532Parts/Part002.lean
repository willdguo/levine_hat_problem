import Levine.ChartWalshData.SignedPivot4_3532Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 3532 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3532


namespace Levine.ChartWalshPrice.SignedPivot4_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 3532 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3532


namespace Levine.ChartWalshPrice.SignedPivot4_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0x9d009d009d009d009d009d009d009d007b00e6001600950074002400730092]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x2200220022002200220022002200220071007100e1002200b10011007100b1, fill 0x6602660266026602660266026602660254015401521166025321554154015321⟩,
  ⟨fill 0x7100710071007100710071007100710034002200b2007100e20042003400f4, fill 0x5401540154015401540154015401540178086602601254016122674278087f28⟩,
  ⟨fill 0x34003400340034003400340034003400220008000800080008000800080008, fill 0x7808780878087808780878087808780866027f807f807f807f807f807f807f80⟩,
  ⟨fill 0x340000003400000000002200e2, fill 0x7808000078080000000066026122⟩], [
  ⟨0, 1, fill 0x702c702c702c702c702c702c702c702c640652a062a4529023dc139c4c842412⟩,
  ⟨0, 2, fill 0x5411541154115411541154115411541170380a2a60121801216a03560a0e0578⟩,
  ⟨0, 3, fill 0x4ca000004c9000000000528423dc⟩,
  ⟨1, 2, fill 0x6412641264126412641264126412641254051801423d0a1a036d116906010000⟩,
  ⟨1, 3, fill 0x4ca000004c900000000052840000⟩,
  ⟨2, 3, fill 0x379⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3532


namespace Levine.ChartWalshPrice.SignedPivot4_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 3532 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3532
