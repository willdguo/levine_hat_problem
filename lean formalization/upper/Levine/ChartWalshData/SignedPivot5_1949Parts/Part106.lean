import Levine.ChartWalshData.SignedPivot5_1949Parts.Part104

namespace Levine.ChartWalshPrice.SignedPivot5_1949

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet21_ok : packet21.valid 5 1949 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 1949 ledger0.rates packet21 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1949


namespace Levine.ChartWalshPrice.SignedPivot5_1949

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block21 : Section.Block 5 1949 := ⟨ledger0, packet21, ⟨packet21_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1949
