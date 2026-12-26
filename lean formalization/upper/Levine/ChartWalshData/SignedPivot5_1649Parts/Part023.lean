import Levine.ChartWalshData.SignedPivot5_1649Parts.Part022

namespace Levine.ChartWalshPrice.SignedPivot5_1649

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def packets : List (Section.Scores.Priced 5 1649) := [⟨block0, ⟨paid0⟩⟩, ⟨block1, ⟨paid1⟩⟩]

def signedGate := Section.Scores.guard packets


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1649
