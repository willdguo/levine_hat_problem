import Levine.ChartWalshData.ForcedK4_205Parts.DataLiterals

namespace Levine.ChartWalshPrice.ForcedK4_205
open Adaptive SpaceCensus GraphCutSpan.Kernel ChartWalsh.Intervals
open Levine.ChartForcedK4
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def scoreCut (s : Fin 3) (j : Nat) : Bool :=
  if h : j < 256 then
    decide (Levine.ChartForcedK4.score core.slots s
      (Levine.PhysicalCutMasks.cachedField (r:=4) 205 ⟨j,h⟩) ≤
      (core.planes s).atCut j)
  else false

end Levine.ChartWalshPrice.ForcedK4_205
