import Levine.GradientSigning
import Levine.RankSevenTwo.Orbits

namespace Levine.RankSeven.Two.Sign3

open Anchor CutSpace QuotientBridge GradientSigning GraphicGradient
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

def form : PhysicalBasis.Form 8 := (forms 3).form
def a := GradientSigning.columns ![192, 96, 164, 1, 2, 6, 4, 33, 8, 16, 129, 32, 28, 64, 128]
def n := GradientSigning.columns ![64, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0]
private def mat := binary form

private def e0_7 : Support mat := link mat 0 7 (by decide +kernel)
private def e5_7 : Support mat := link mat 5 7 (by decide +kernel)
private def e5_2 : Support mat := link mat 5 2 (by decide +kernel)
private def e2_2 : Support mat := link mat 2 2 (by decide +kernel)
private def e2_12 : Support mat := link mat 2 12 (by decide +kernel)
private def e1_5 : Support mat := link mat 1 5 (by decide +kernel)
private def e2_5 : Support mat := link mat 2 5 (by decide +kernel)
private def e3_12 : Support mat := link mat 3 12 (by decide +kernel)
private def e4_12 : Support mat := link mat 4 12 (by decide +kernel)
private def e6_1 : Support mat := link mat 6 1 (by decide +kernel)
private def e5_1 : Support mat := link mat 5 1 (by decide +kernel)
private def e7_2 : Support mat := link mat 7 2 (by decide +kernel)
private def e7_0 : Support mat := link mat 7 0 (by decide +kernel)
private def e0_3 : Support mat := link mat 0 3 (by decide +kernel)
private def e1_4 : Support mat := link mat 1 4 (by decide +kernel)
private def e2_6 : Support mat := link mat 2 6 (by decide +kernel)
private def e3_8 : Support mat := link mat 3 8 (by decide +kernel)
private def e4_9 : Support mat := link mat 4 9 (by decide +kernel)
private def e7_10 : Support mat := link mat 7 10 (by decide +kernel)
private def e5_11 : Support mat := link mat 5 11 (by decide +kernel)
private def e6_13 : Support mat := link mat 6 13 (by decide +kernel)
private def e7_14 : Support mat := link mat 7 14 (by decide +kernel)
private def q0 : Cycle mat where
  size := 3
  row := ⟨![0, 7, 5], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![10, 2, 7]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def q1 : Cycle mat where
  size := 3
  row := ⟨![6, 7, 5], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![0, 2, 1]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def cycles : Fin 2 → Cycle mat := ![q0, q1]
private def p : Fin 8 → List (Support mat) := ![[e0_7, e5_7, e5_2, e2_2, e2_12], [e1_5, e2_5, e2_12], [e2_12], [e3_12], [e4_12], [e5_2, e2_2, e2_12], [e6_1, e5_1, e5_2, e2_2, e2_12], [e7_2, e2_2, e2_12]]
private def c : Fin 15 → List (Support mat) := ![[e7_0, e7_2, e2_2, e2_12], [e5_1, e5_2, e2_2, e2_12], [e2_2, e2_12], [e0_3, e0_7, e5_7, e5_2, e2_2, e2_12], [e1_4, e1_5, e2_5, e2_12], [e2_5, e2_12], [e2_6, e2_12], [e5_7, e5_2, e2_2, e2_12], [e3_8, e3_12], [e4_9, e4_12], [e7_10, e7_2, e2_2, e2_12], [e5_11, e5_2, e2_2, e2_12], [], [e6_13, e6_1, e5_1, e5_2, e2_2, e2_12], [e7_14, e7_2, e2_2, e2_12]]
private def split (t : Fin 8) (v : Fin 15) : List (Fin 2) :=
  if t == 6 && v == 0 then [1] else if t == 0 && v == 10 then [0] else []

private theorem allPaths : Verified cycles p c split := by
  unfold Verified
  decide +kernel

theorem signed : Certified (binary form) a n := by
  refine ⟨?_, 2, cycles, spans cycles p c split allPaths, ?_⟩
  · decide +kernel
  · decide +kernel

end Levine.RankSeven.Two.Sign3
