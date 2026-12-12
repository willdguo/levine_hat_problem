import Levine.GradientSigning
import Levine.RankSevenTwo.Orbits

namespace Levine.RankSeven.Two.Sign10

open Anchor CutSpace QuotientBridge GradientSigning GraphicGradient
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

def form : PhysicalBasis.Form 7 := (forms 10).form
def a := GradientSigning.columns ![1, 2, 15, 96, 4, 8, 16, 32, 48, 28, 35, 64, 1, 66, 67]
def n := GradientSigning.columns ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 3]
private def mat := binary form

private def e0_10 : Support mat := link mat 0 10 (by decide +kernel)
private def e5_10 : Support mat := link mat 5 10 (by decide +kernel)
private def e5_3 : Support mat := link mat 5 3 (by decide +kernel)
private def e1_10 : Support mat := link mat 1 10 (by decide +kernel)
private def e2_9 : Support mat := link mat 2 9 (by decide +kernel)
private def e4_9 : Support mat := link mat 4 9 (by decide +kernel)
private def e4_8 : Support mat := link mat 4 8 (by decide +kernel)
private def e5_8 : Support mat := link mat 5 8 (by decide +kernel)
private def e3_9 : Support mat := link mat 3 9 (by decide +kernel)
private def e6_3 : Support mat := link mat 6 3 (by decide +kernel)
private def e0_0 : Support mat := link mat 0 0 (by decide +kernel)
private def e1_1 : Support mat := link mat 1 1 (by decide +kernel)
private def e0_2 : Support mat := link mat 0 2 (by decide +kernel)
private def e2_4 : Support mat := link mat 2 4 (by decide +kernel)
private def e3_5 : Support mat := link mat 3 5 (by decide +kernel)
private def e4_6 : Support mat := link mat 4 6 (by decide +kernel)
private def e5_7 : Support mat := link mat 5 7 (by decide +kernel)
private def e6_11 : Support mat := link mat 6 11 (by decide +kernel)
private def e0_12 : Support mat := link mat 0 12 (by decide +kernel)
private def e6_13 : Support mat := link mat 6 13 (by decide +kernel)
private def e6_14 : Support mat := link mat 6 14 (by decide +kernel)
private def q0 : Cycle mat where
  size := 3
  row := ⟨![0, 6, 5], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![14, 3, 10]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def q1 : Cycle mat where
  size := 2
  row := ⟨![1, 0], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![2, 10]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def q2 : Cycle mat where
  size := 3
  row := ⟨![1, 6, 5], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![13, 3, 10]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def q3 : Cycle mat where
  size := 3
  row := ⟨![1, 6, 5], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![14, 3, 10]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def q4 : Cycle mat where
  size := 4
  row := ⟨![2, 0, 5, 4], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![2, 10, 8, 9]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def q5 : Cycle mat where
  size := 4
  row := ⟨![3, 0, 5, 4], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![2, 10, 8, 9]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def cycles : Fin 6 → Cycle mat := ![q0, q1, q2, q3, q4, q5]
private def p : Fin 7 → List (Support mat) := ![[e0_10, e5_10, e5_3], [e1_10, e5_10, e5_3], [e2_9, e4_9, e4_8, e5_8, e5_3], [e3_9, e4_9, e4_8, e5_8, e5_3], [e4_8, e5_8, e5_3], [e5_3], [e6_3]]
private def c : Fin 15 → List (Support mat) := ![[e0_0, e0_10, e5_10, e5_3], [e1_1, e1_10, e5_10, e5_3], [e0_2, e0_10, e5_10, e5_3], [], [e2_4, e2_9, e4_9, e4_8, e5_8, e5_3], [e3_5, e3_9, e4_9, e4_8, e5_8, e5_3], [e4_6, e4_8, e5_8, e5_3], [e5_7, e5_3], [e5_8, e5_3], [e4_9, e4_8, e5_8, e5_3], [e5_10, e5_3], [e6_11, e6_3], [e0_12, e0_10, e5_10, e5_3], [e6_13, e6_3], [e6_14, e6_3]]
private def split (t : Fin 7) (v : Fin 15) : List (Fin 6) :=
  if t == 3 && v == 2 then [5] else if t == 2 && v == 2 then [4] else if t == 1 && v == 14 then [3] else if t == 1 && v == 13 then [2] else if t == 1 && v == 2 then [1] else if t == 0 && v == 14 then [0] else []

private theorem allPaths : Verified cycles p c split := by
  unfold Verified
  decide +kernel

theorem signed : Certified (binary form) a n := by
  refine ⟨?_, 6, cycles, spans cycles p c split allPaths, ?_⟩
  · decide +kernel
  · decide +kernel

end Levine.RankSeven.Two.Sign10
