import Levine.ChartWalshData.SignedPivot3_307Parts.Group029


namespace Levine.ChartWalshPrice.SignedPivot3_307

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def packets : List (Section.Scores.Priced 3 307) := [⟨block0, ⟨paid0⟩⟩, ⟨block1, ⟨paid1⟩⟩, ⟨block2, ⟨paid2⟩⟩, ⟨block3, ⟨paid3⟩⟩]

def signedGate := Section.Scores.guard packets


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_307
