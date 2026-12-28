import Levine.ChartWalshData.ForcedK4_205Parts.DataLiterals

namespace Levine.ChartWalshPrice.ForcedK4_205
open Adaptive SpaceCensus GraphCutSpan.Kernel ChartWalsh.Intervals
open Levine.ChartForcedK4
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem chars : ∀ t : Anchor.Four,Tetrahedron.evenTriangles
    (fun v => CutSpace.member t (edges core.slots v)) := by
  intro t
  have h : ∀ a : Anchor.Four, triangleTest (fun v => CutSpace.member a (edges core.slots v)) = true := by decide +kernel
  exact (triangleTest_iff _).mp (h t)

end Levine.ChartWalshPrice.ForcedK4_205
