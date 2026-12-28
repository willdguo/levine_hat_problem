import Levine.ChartWalshData.SignedPivot5_954Parts.Part141

namespace Levine.ChartWalshPrice.SignedPivot5_954

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet30_ok : packet30.valid 5 954 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 954 ledger0.rates packet30 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_954


namespace Levine.ChartWalshPrice.SignedPivot5_954

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block30 : Section.Block 5 954 := ⟨ledger0, packet30, ⟨packet30_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_954
