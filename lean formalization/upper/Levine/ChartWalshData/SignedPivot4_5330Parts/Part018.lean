import Levine.ChartWalshData.SignedPivot4_5330Parts.Part017

namespace Levine.ChartWalshPrice.SignedPivot4_5330

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def packets : List (Section.Scores.Priced 4 5330) := [⟨block0, ⟨paid0⟩⟩, ⟨block1, ⟨paid1⟩⟩]

def guard := Section.Scores.guard packets


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5330
