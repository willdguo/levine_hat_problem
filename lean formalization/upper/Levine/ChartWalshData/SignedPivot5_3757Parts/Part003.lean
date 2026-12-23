import Levine.ChartWalshData.SignedPivot5_3757Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_3757

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 3 0

def blocks := masks 9 3 [
  0x1f801f801f801f80168009401e101d1]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x5100510051005101a2002200a201a2, fill 0x50415041504150413c2266226c223c22⟩,
  ⟨fill 0xa200a200a200a200c8014800c800c8, fill 0x6c226c226c226c2270802a8070807080⟩,
  ⟨fill 0x340034003400340140013401400140, fill 0x78287828782878285500282855005500⟩,
  ⟨fill 0x1400140014001400000000000000000, fill 0x55005500550055000000000000000000⟩], [
  ⟨0, 1, fill 0x5500283955005500⟩,
  ⟨0, 2, fill 0x500250025002500270882a8070887088⟩,
  ⟨0, 3, fill 0x50025002500250020000000000000000⟩,
  ⟨1, 2, fill 0x5500550055005500341e2233661f361a⟩,
  ⟨1, 3, fill 0x50285028502850280000000000000000⟩,
  ⟨2, 3, fill 0x16251625162516250000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3757
