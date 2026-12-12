import Levine.GradientSigning
import Levine.RankSevenTwo.Orbits

namespace Levine.RankSeven.Two.Sign5

open Anchor CutSpace QuotientBridge GradientSigning GraphicGradient
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

def form : PhysicalBasis.Form 8 := (forms 5).form
def a := GradientSigning.columns ![192, 96, 1, 2, 165, 4, 8, 34, 212, 16, 130, 32, 90, 64, 128]
def n := GradientSigning.columns ![128, 32, 0, 0, 128, 0, 0, 0, 128, 0, 0, 0, 0, 0, 0]
private def mat := binary form

private def e0_4 : Support mat := link mat 0 4 (by decide +kernel)
private def e5_4 : Support mat := link mat 5 4 (by decide +kernel)
private def e5_7 : Support mat := link mat 5 7 (by decide +kernel)
private def e1_7 : Support mat := link mat 1 7 (by decide +kernel)
private def e1_12 : Support mat := link mat 1 12 (by decide +kernel)
private def e2_8 : Support mat := link mat 2 8 (by decide +kernel)
private def e4_8 : Support mat := link mat 4 8 (by decide +kernel)
private def e4_12 : Support mat := link mat 4 12 (by decide +kernel)
private def e3_12 : Support mat := link mat 3 12 (by decide +kernel)
private def e6_12 : Support mat := link mat 6 12 (by decide +kernel)
private def e7_10 : Support mat := link mat 7 10 (by decide +kernel)
private def e1_10 : Support mat := link mat 1 10 (by decide +kernel)
private def e6_0 : Support mat := link mat 6 0 (by decide +kernel)
private def e6_1 : Support mat := link mat 6 1 (by decide +kernel)
private def e0_2 : Support mat := link mat 0 2 (by decide +kernel)
private def e1_3 : Support mat := link mat 1 3 (by decide +kernel)
private def e2_5 : Support mat := link mat 2 5 (by decide +kernel)
private def e3_6 : Support mat := link mat 3 6 (by decide +kernel)
private def e4_9 : Support mat := link mat 4 9 (by decide +kernel)
private def e5_11 : Support mat := link mat 5 11 (by decide +kernel)
private def e6_13 : Support mat := link mat 6 13 (by decide +kernel)
private def e7_14 : Support mat := link mat 7 14 (by decide +kernel)
private def q0 : Cycle mat where
  size := 4
  row := ⟨![2, 5, 1, 4], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![4, 7, 12, 8]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def q1 : Cycle mat where
  size := 3
  row := ⟨![5, 6, 1], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![1, 12, 7]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def q2 : Cycle mat where
  size := 2
  row := ⟨![6, 4], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![8, 12]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def q3 : Cycle mat where
  size := 3
  row := ⟨![7, 6, 1], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![0, 12, 10]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def q4 : Cycle mat where
  size := 3
  row := ⟨![7, 5, 1], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![4, 7, 10]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def q5 : Cycle mat where
  size := 3
  row := ⟨![7, 4, 1], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![8, 12, 10]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def cycles : Fin 6 → Cycle mat := ![q0, q1, q2, q3, q4, q5]
private def p : Fin 8 → List (Support mat) := ![[e0_4, e5_4, e5_7, e1_7, e1_12], [e1_12], [e2_8, e4_8, e4_12], [e3_12], [e4_12], [e5_7, e1_7, e1_12], [e6_12], [e7_10, e1_10, e1_12]]
private def c : Fin 15 → List (Support mat) := ![[e6_0, e6_12], [e6_1, e6_12], [e0_2, e0_4, e5_4, e5_7, e1_7, e1_12], [e1_3, e1_12], [e5_4, e5_7, e1_7, e1_12], [e2_5, e2_8, e4_8, e4_12], [e3_6, e3_12], [e1_7, e1_12], [e4_8, e4_12], [e4_9, e4_12], [e1_10, e1_12], [e5_11, e5_7, e1_7, e1_12], [], [e6_13, e6_12], [e7_14, e7_10, e1_10, e1_12]]
private def split (t : Fin 8) (v : Fin 15) : List (Fin 6) :=
  if t == 7 && v == 8 then [5] else if t == 7 && v == 4 then [4] else if t == 7 && v == 0 then [3] else if t == 6 && v == 8 then [2] else if t == 5 && v == 1 then [1] else if t == 2 && v == 4 then [0] else []

private theorem allPaths : Verified cycles p c split := by
  unfold Verified
  decide +kernel

theorem signed : Certified (binary form) a n := by
  refine ⟨?_, 6, cycles, spans cycles p c split allPaths, ?_⟩
  · decide +kernel
  · decide +kernel

end Levine.RankSeven.Two.Sign5
