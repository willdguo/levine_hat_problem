import Levine.ChartWalshData.SignedPivot4_5236Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid18 : Section.Scores.paid block18 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def packets : List (Section.Scores.Priced 4 5236) := [⟨block0, ⟨paid0⟩⟩, ⟨block1, ⟨paid1⟩⟩, ⟨block2, ⟨paid2⟩⟩, ⟨block3, ⟨paid3⟩⟩, ⟨block4, ⟨paid4⟩⟩, ⟨block5, ⟨paid5⟩⟩, ⟨block6, ⟨paid6⟩⟩, ⟨block7, ⟨paid7⟩⟩, ⟨block8, ⟨paid8⟩⟩, ⟨block9, ⟨paid9⟩⟩, ⟨block10, ⟨paid10⟩⟩, ⟨block11, ⟨paid11⟩⟩, ⟨block12, ⟨paid12⟩⟩, ⟨block13, ⟨paid13⟩⟩, ⟨block14, ⟨paid14⟩⟩, ⟨block15, ⟨paid15⟩⟩, ⟨block16, ⟨paid16⟩⟩, ⟨block17, ⟨paid17⟩⟩, ⟨block18, ⟨paid18⟩⟩]

def signedGate := Section.Scores.guard packets


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem signedGate_ok : Pivot.Spaces.Safe 4 5236 signedGate :=
  Section.Scores.safe patterns4 packets


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def route := Pivot.Spaces.alternate blockGate signedGate


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem route_ok : Pivot.Spaces.Safe 4 5236 route :=
  Pivot.Spaces.Safe.alternate blockGate_ok signedGate_ok


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def tickets : Array (Pivot.Ticket 4 5236) := #[]

def prices := Pivot.Spaces.alternate route (Pivot.paidMask tickets)

def guard := prices


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236
