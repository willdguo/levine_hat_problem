import Levine.ChartWalshData.SignedPivot3_1491Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot3_1491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def packets : List (Section.Scores.Priced 3 1491) := [⟨block0, ⟨paid0⟩⟩, ⟨block1, ⟨paid1⟩⟩, ⟨block2, ⟨paid2⟩⟩, ⟨block3, ⟨paid3⟩⟩, ⟨block4, ⟨paid4⟩⟩, ⟨block5, ⟨paid5⟩⟩]

def guard := Section.Scores.guard packets


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1491


namespace Levine.ChartWalshPrice.SignedPivot3_1491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 3 1491 guard :=
  Section.Scores.safe patterns3 packets


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1491


namespace Levine.ChartWalshPrice.SignedPivot3_1491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 3) := [
  ⟨[], []⟩]

end Levine.ChartWalshPrice.SignedPivot3_1491


namespace Levine.ChartWalshPrice.SignedPivot3_1491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 1491) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot3_1491
