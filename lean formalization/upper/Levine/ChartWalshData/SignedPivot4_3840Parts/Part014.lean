import Levine.ChartWalshData.SignedPivot4_3840Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot4_3840

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet8_ok : packet8.valid 4 3840 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3840 ledger0.rates packet8 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3840


namespace Levine.ChartWalshPrice.SignedPivot4_3840

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block8 : Section.Block 4 3840 := ⟨ledger0, packet8, ⟨packet8_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3840


namespace Levine.ChartWalshPrice.SignedPivot4_3840

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid8 : Section.Scores.paid block8 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3840


namespace Levine.ChartWalshPrice.SignedPivot4_3840

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def packets : List (Section.Scores.Priced 4 3840) := [⟨block0, ⟨paid0⟩⟩, ⟨block1, ⟨paid1⟩⟩, ⟨block2, ⟨paid2⟩⟩, ⟨block3, ⟨paid3⟩⟩, ⟨block4, ⟨paid4⟩⟩, ⟨block5, ⟨paid5⟩⟩, ⟨block6, ⟨paid6⟩⟩, ⟨block7, ⟨paid7⟩⟩, ⟨block8, ⟨paid8⟩⟩]

def signedGate := Section.Scores.guard packets


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3840
