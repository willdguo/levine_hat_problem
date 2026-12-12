import Levine.GradientSigning
import Levine.RankSevenTwo.Orbits

namespace Levine.RankSeven.Two.Sign9

open Anchor CutSpace QuotientBridge GradientSigning GraphicGradient
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

def form : PhysicalBasis.Form 7 := (forms 9).form
def a := GradientSigning.columns ![96, 33, 1, 2, 4, 68, 8, 3, 16, 52, 66, 1, 30, 32, 64]
def n := GradientSigning.columns ![0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0]
private def mat := binary form

private def e0_7 : Support mat := link mat 0 7 (by decide +kernel)
private def e1_7 : Support mat := link mat 1 7 (by decide +kernel)
private def e1_3 : Support mat := link mat 1 3 (by decide +kernel)
private def e2_12 : Support mat := link mat 2 12 (by decide +kernel)
private def e1_12 : Support mat := link mat 1 12 (by decide +kernel)
private def e3_12 : Support mat := link mat 3 12 (by decide +kernel)
private def e4_12 : Support mat := link mat 4 12 (by decide +kernel)
private def e5_1 : Support mat := link mat 5 1 (by decide +kernel)
private def e0_1 : Support mat := link mat 0 1 (by decide +kernel)
private def e6_10 : Support mat := link mat 6 10 (by decide +kernel)
private def e1_10 : Support mat := link mat 1 10 (by decide +kernel)
private def e6_0 : Support mat := link mat 6 0 (by decide +kernel)
private def e0_2 : Support mat := link mat 0 2 (by decide +kernel)
private def e2_4 : Support mat := link mat 2 4 (by decide +kernel)
private def e6_5 : Support mat := link mat 6 5 (by decide +kernel)
private def e3_6 : Support mat := link mat 3 6 (by decide +kernel)
private def e4_8 : Support mat := link mat 4 8 (by decide +kernel)
private def e2_9 : Support mat := link mat 2 9 (by decide +kernel)
private def e0_11 : Support mat := link mat 0 11 (by decide +kernel)
private def e5_13 : Support mat := link mat 5 13 (by decide +kernel)
private def e6_14 : Support mat := link mat 6 14 (by decide +kernel)
private def q0 : Cycle mat where
  size := 3
  row := ⟨![2, 6, 1], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![5, 10, 12]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def q1 : Cycle mat where
  size := 2
  row := ⟨![4, 2], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![9, 12]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def q2 : Cycle mat where
  size := 4
  row := ⟨![5, 6, 1, 0], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![0, 10, 7, 1]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def q3 : Cycle mat where
  size := 4
  row := ⟨![5, 2, 1, 0], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![9, 12, 7, 1]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def cycles : Fin 4 → Cycle mat := ![q0, q1, q2, q3]
private def p : Fin 7 → List (Support mat) := ![[e0_7, e1_7, e1_3], [e1_3], [e2_12, e1_12, e1_3], [e3_12, e1_12, e1_3], [e4_12, e1_12, e1_3], [e5_1, e0_1, e0_7, e1_7, e1_3], [e6_10, e1_10, e1_3]]
private def c : Fin 15 → List (Support mat) := ![[e6_0, e6_10, e1_10, e1_3], [e0_1, e0_7, e1_7, e1_3], [e0_2, e0_7, e1_7, e1_3], [], [e2_4, e2_12, e1_12, e1_3], [e6_5, e6_10, e1_10, e1_3], [e3_6, e3_12, e1_12, e1_3], [e1_7, e1_3], [e4_8, e4_12, e1_12, e1_3], [e2_9, e2_12, e1_12, e1_3], [e1_10, e1_3], [e0_11, e0_7, e1_7, e1_3], [e1_12, e1_3], [e5_13, e5_1, e0_1, e0_7, e1_7, e1_3], [e6_14, e6_10, e1_10, e1_3]]
private def split (t : Fin 7) (v : Fin 15) : List (Fin 4) :=
  if t == 5 && v == 9 then [3] else if t == 5 && v == 0 then [2] else if t == 4 && v == 9 then [1] else if t == 2 && v == 5 then [0] else []

private theorem allPaths : Verified cycles p c split := by
  unfold Verified
  decide +kernel

theorem signed : Certified (binary form) a n := by
  refine ⟨?_, 4, cycles, spans cycles p c split allPaths, ?_⟩
  · decide +kernel
  · decide +kernel

end Levine.RankSeven.Two.Sign9
