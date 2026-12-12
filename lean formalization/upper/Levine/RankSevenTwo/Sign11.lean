import Levine.GradientSigning
import Levine.RankSevenTwo.Orbits

namespace Levine.RankSeven.Two.Sign11

open Anchor CutSpace QuotientBridge GradientSigning GraphicGradient
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

def form : PhysicalBasis.Form 7 := (forms 11).form
def a := GradientSigning.columns ![96, 48, 24, 1, 2, 74, 4, 17, 8, 42, 65, 16, 15, 32, 64]
def n := GradientSigning.columns ![0, 0, 8, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0]
private def mat := binary form

private def e0_3 : Support mat := link mat 0 3 (by decide +kernel)
private def e1_12 : Support mat := link mat 1 12 (by decide +kernel)
private def e0_12 : Support mat := link mat 0 12 (by decide +kernel)
private def e2_12 : Support mat := link mat 2 12 (by decide +kernel)
private def e3_12 : Support mat := link mat 3 12 (by decide +kernel)
private def e4_7 : Support mat := link mat 4 7 (by decide +kernel)
private def e0_7 : Support mat := link mat 0 7 (by decide +kernel)
private def e5_1 : Support mat := link mat 5 1 (by decide +kernel)
private def e4_1 : Support mat := link mat 4 1 (by decide +kernel)
private def e6_10 : Support mat := link mat 6 10 (by decide +kernel)
private def e0_10 : Support mat := link mat 0 10 (by decide +kernel)
private def e6_0 : Support mat := link mat 6 0 (by decide +kernel)
private def e4_2 : Support mat := link mat 4 2 (by decide +kernel)
private def e1_4 : Support mat := link mat 1 4 (by decide +kernel)
private def e6_5 : Support mat := link mat 6 5 (by decide +kernel)
private def e2_6 : Support mat := link mat 2 6 (by decide +kernel)
private def e3_8 : Support mat := link mat 3 8 (by decide +kernel)
private def e1_9 : Support mat := link mat 1 9 (by decide +kernel)
private def e4_11 : Support mat := link mat 4 11 (by decide +kernel)
private def e5_13 : Support mat := link mat 5 13 (by decide +kernel)
private def e6_14 : Support mat := link mat 6 14 (by decide +kernel)
private def q0 : Cycle mat where
  size := 3
  row := ⟨![1, 6, 0], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![5, 10, 12]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def q1 : Cycle mat where
  size := 3
  row := ⟨![3, 4, 0], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![2, 7, 12]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def q2 : Cycle mat where
  size := 3
  row := ⟨![3, 6, 0], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![5, 10, 12]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def q3 : Cycle mat where
  size := 2
  row := ⟨![3, 1], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![9, 12]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def q4 : Cycle mat where
  size := 4
  row := ⟨![5, 6, 0, 4], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![0, 10, 7, 1]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def q5 : Cycle mat where
  size := 4
  row := ⟨![5, 1, 0, 4], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![9, 12, 7, 1]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def cycles : Fin 6 → Cycle mat := ![q0, q1, q2, q3, q4, q5]
private def p : Fin 7 → List (Support mat) := ![[e0_3], [e1_12, e0_12, e0_3], [e2_12, e0_12, e0_3], [e3_12, e0_12, e0_3], [e4_7, e0_7, e0_3], [e5_1, e4_1, e4_7, e0_7, e0_3], [e6_10, e0_10, e0_3]]
private def c : Fin 15 → List (Support mat) := ![[e6_0, e6_10, e0_10, e0_3], [e4_1, e4_7, e0_7, e0_3], [e4_2, e4_7, e0_7, e0_3], [], [e1_4, e1_12, e0_12, e0_3], [e6_5, e6_10, e0_10, e0_3], [e2_6, e2_12, e0_12, e0_3], [e0_7, e0_3], [e3_8, e3_12, e0_12, e0_3], [e1_9, e1_12, e0_12, e0_3], [e0_10, e0_3], [e4_11, e4_7, e0_7, e0_3], [e0_12, e0_3], [e5_13, e5_1, e4_1, e4_7, e0_7, e0_3], [e6_14, e6_10, e0_10, e0_3]]
private def split (t : Fin 7) (v : Fin 15) : List (Fin 6) :=
  if t == 5 && v == 9 then [5] else if t == 5 && v == 0 then [4] else if t == 3 && v == 9 then [3] else if t == 3 && v == 5 then [2] else if t == 3 && v == 2 then [1] else if t == 1 && v == 5 then [0] else []

private theorem allPaths : Verified cycles p c split := by
  unfold Verified
  decide +kernel

theorem signed : Certified (binary form) a n := by
  refine ⟨?_, 6, cycles, spans cycles p c split allPaths, ?_⟩
  · decide +kernel
  · decide +kernel

end Levine.RankSeven.Two.Sign11
