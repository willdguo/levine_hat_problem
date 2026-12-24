import Levine.ChartWalshData.SignedPivot4_5309Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet17_ok : packet17.valid 4 5309 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5309 ledger0.rates packet17 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block17 : Section.Block 4 5309 := ⟨ledger0, packet17, ⟨packet17_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid17 : Section.Scores.paid block17 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def packets : List (Section.Scores.Priced 4 5309) := [⟨block0, ⟨paid0⟩⟩, ⟨block1, ⟨paid1⟩⟩, ⟨block2, ⟨paid2⟩⟩, ⟨block3, ⟨paid3⟩⟩, ⟨block4, ⟨paid4⟩⟩, ⟨block5, ⟨paid5⟩⟩, ⟨block6, ⟨paid6⟩⟩, ⟨block7, ⟨paid7⟩⟩, ⟨block8, ⟨paid8⟩⟩, ⟨block9, ⟨paid9⟩⟩, ⟨block10, ⟨paid10⟩⟩, ⟨block11, ⟨paid11⟩⟩, ⟨block12, ⟨paid12⟩⟩, ⟨block13, ⟨paid13⟩⟩, ⟨block14, ⟨paid14⟩⟩, ⟨block15, ⟨paid15⟩⟩, ⟨block16, ⟨paid16⟩⟩, ⟨block17, ⟨paid17⟩⟩]

def signedGate := Section.Scores.guard packets


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem signedGate_ok : Pivot.Spaces.Safe 4 5309 signedGate :=
  Section.Scores.safe patterns4 packets


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def route := Pivot.Spaces.alternate blockGate signedGate


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem route_ok : Pivot.Spaces.Safe 4 5309 route :=
  Pivot.Spaces.Safe.alternate blockGate_ok signedGate_ok


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def tickets : Array (Pivot.Ticket 4 5309) := #[]

def prices := Pivot.Spaces.alternate route (Pivot.paidMask tickets)

def guard := prices


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309
