import Levine.ChartWalshData.SignedPivot5_1722Parts.Part084

namespace Levine.ChartWalshPrice.SignedPivot5_1722

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet16_ok : packet16.valid 5 1722 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 1722 ledger0.rates packet16 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1722


namespace Levine.ChartWalshPrice.SignedPivot5_1722

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block16 : Section.Block 5 1722 := ⟨ledger0, packet16, ⟨packet16_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1722
