import Levine.GradientSigning
import Levine.RankSevenTwo.Orbits

namespace Levine.RankSeven.Two.Sign8

open Anchor CutSpace QuotientBridge GradientSigning GraphicGradient
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

def form : PhysicalBasis.Form 7 := (forms 8).form
def a := GradientSigning.columns ![1, 2, 4, 97, 15, 8, 16, 35, 24, 21, 32, 66, 36, 64, 65]
def n := GradientSigning.columns ![0, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 2, 4, 0, 0]
private def mat := binary form

private def e0_3 : Support mat := link mat 0 3 (by decide +kernel)
private def e1_4 : Support mat := link mat 1 4 (by decide +kernel)
private def e0_4 : Support mat := link mat 0 4 (by decide +kernel)
private def e2_4 : Support mat := link mat 2 4 (by decide +kernel)
private def e3_4 : Support mat := link mat 3 4 (by decide +kernel)
private def e4_9 : Support mat := link mat 4 9 (by decide +kernel)
private def e0_9 : Support mat := link mat 0 9 (by decide +kernel)
private def e5_3 : Support mat := link mat 5 3 (by decide +kernel)
private def e6_3 : Support mat := link mat 6 3 (by decide +kernel)
private def e0_0 : Support mat := link mat 0 0 (by decide +kernel)
private def e1_1 : Support mat := link mat 1 1 (by decide +kernel)
private def e2_2 : Support mat := link mat 2 2 (by decide +kernel)
private def e3_5 : Support mat := link mat 3 5 (by decide +kernel)
private def e4_6 : Support mat := link mat 4 6 (by decide +kernel)
private def e0_7 : Support mat := link mat 0 7 (by decide +kernel)
private def e3_8 : Support mat := link mat 3 8 (by decide +kernel)
private def e5_10 : Support mat := link mat 5 10 (by decide +kernel)
private def e6_11 : Support mat := link mat 6 11 (by decide +kernel)
private def e5_12 : Support mat := link mat 5 12 (by decide +kernel)
private def e6_13 : Support mat := link mat 6 13 (by decide +kernel)
private def e0_14 : Support mat := link mat 0 14 (by decide +kernel)
private def q0 : Cycle mat where
  size := 2
  row := ⟨![1, 0], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![7, 4]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def q1 : Cycle mat where
  size := 3
  row := ⟨![1, 6, 0], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![11, 3, 4]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def q2 : Cycle mat where
  size := 2
  row := ⟨![2, 0], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![9, 4]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def q3 : Cycle mat where
  size := 3
  row := ⟨![2, 5, 0], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![12, 3, 4]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def q4 : Cycle mat where
  size := 3
  row := ⟨![4, 3, 0], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![8, 4, 9]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def q5 : Cycle mat where
  size := 2
  row := ⟨![5, 0], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![7, 3]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def q6 : Cycle mat where
  size := 2
  row := ⟨![6, 0], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![14, 3]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def cycles : Fin 7 → Cycle mat := ![q0, q1, q2, q3, q4, q5, q6]
private def p : Fin 7 → List (Support mat) := ![[e0_3], [e1_4, e0_4, e0_3], [e2_4, e0_4, e0_3], [e3_4, e0_4, e0_3], [e4_9, e0_9, e0_3], [e5_3], [e6_3]]
private def c : Fin 15 → List (Support mat) := ![[e0_0, e0_3], [e1_1, e1_4, e0_4, e0_3], [e2_2, e2_4, e0_4, e0_3], [], [e0_4, e0_3], [e3_5, e3_4, e0_4, e0_3], [e4_6, e4_9, e0_9, e0_3], [e0_7, e0_3], [e3_8, e3_4, e0_4, e0_3], [e0_9, e0_3], [e5_10, e5_3], [e6_11, e6_3], [e5_12, e5_3], [e6_13, e6_3], [e0_14, e0_3]]
private def split (t : Fin 7) (v : Fin 15) : List (Fin 7) :=
  if t == 6 && v == 14 then [6] else if t == 5 && v == 7 then [5] else if t == 4 && v == 8 then [4] else if t == 2 && v == 12 then [3] else if t == 2 && v == 9 then [2] else if t == 1 && v == 11 then [1] else if t == 1 && v == 7 then [0] else []

private theorem allPaths : Verified cycles p c split := by
  unfold Verified
  decide +kernel

theorem signed : Certified (binary form) a n := by
  refine ⟨?_, 7, cycles, spans cycles p c split allPaths, ?_⟩
  · decide +kernel
  · decide +kernel

end Levine.RankSeven.Two.Sign8
