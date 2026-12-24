import Levine.ChartWalshData.SignedPivot4_2585Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_2585

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 2585 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2585


namespace Levine.ChartWalshPrice.SignedPivot4_2585

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2585


namespace Levine.ChartWalshPrice.SignedPivot4_2585

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def packets : List (Section.Scores.Priced 4 2585) := [⟨block0, ⟨paid0⟩⟩, ⟨block1, ⟨paid1⟩⟩]

def signedGate := Section.Scores.guard packets


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2585


namespace Levine.ChartWalshPrice.SignedPivot4_2585

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem signedGate_ok : Pivot.Spaces.Safe 4 2585 signedGate :=
  Section.Scores.safe patterns4 packets


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2585
