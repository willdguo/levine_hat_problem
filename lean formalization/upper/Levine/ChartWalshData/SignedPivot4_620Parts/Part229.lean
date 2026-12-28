import Levine.ChartWalshData.SignedPivot4_620Parts.Part227

namespace Levine.ChartWalshPrice.SignedPivot4_620

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet51_ok : packet51.valid 4 620 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 620 ledger0.rates packet51 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_620


namespace Levine.ChartWalshPrice.SignedPivot4_620

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block51 : Section.Block 4 620 := ⟨ledger0, packet51, ⟨packet51_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_620
