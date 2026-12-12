import Levine.GradientSigning
import Levine.RankSevenSixteen.Orbits

namespace Levine.RankSeven.Sixteen.Sign5

open Anchor CutSpace QuotientBridge GradientSigning GraphicGradient
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

def form : PhysicalBasis.Form 8 := (forms 5).form
def a := GradientSigning.columns ![1, 2, 4, 192, 8, 16, 32, 64, 88, 144, 50, 128, 129, 130, 70]
def n := GradientSigning.columns ![0, 0, 0, 0, 0, 0, 0, 0, 16, 0, 2, 0, 0, 0, 2]
private def mat := binary form

private def e0_12 : Support mat := link mat 0 12 (by decide +kernel)
private def e1_13 : Support mat := link mat 1 13 (by decide +kernel)
private def e7_13 : Support mat := link mat 7 13 (by decide +kernel)
private def e7_12 : Support mat := link mat 7 12 (by decide +kernel)
private def e2_14 : Support mat := link mat 2 14 (by decide +kernel)
private def e6_14 : Support mat := link mat 6 14 (by decide +kernel)
private def e6_3 : Support mat := link mat 6 3 (by decide +kernel)
private def e7_3 : Support mat := link mat 7 3 (by decide +kernel)
private def e3_8 : Support mat := link mat 3 8 (by decide +kernel)
private def e6_8 : Support mat := link mat 6 8 (by decide +kernel)
private def e4_9 : Support mat := link mat 4 9 (by decide +kernel)
private def e7_9 : Support mat := link mat 7 9 (by decide +kernel)
private def e5_10 : Support mat := link mat 5 10 (by decide +kernel)
private def e4_10 : Support mat := link mat 4 10 (by decide +kernel)
private def e0_0 : Support mat := link mat 0 0 (by decide +kernel)
private def e1_1 : Support mat := link mat 1 1 (by decide +kernel)
private def e2_2 : Support mat := link mat 2 2 (by decide +kernel)
private def e3_4 : Support mat := link mat 3 4 (by decide +kernel)
private def e4_5 : Support mat := link mat 4 5 (by decide +kernel)
private def e5_6 : Support mat := link mat 5 6 (by decide +kernel)
private def e6_7 : Support mat := link mat 6 7 (by decide +kernel)
private def e7_11 : Support mat := link mat 7 11 (by decide +kernel)
private def q0 : Cycle mat where
  size := 3
  row := ⟨![1, 4, 7], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![10, 9, 13]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def q1 : Cycle mat where
  size := 3
  row := ⟨![1, 6, 7], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![14, 3, 13]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def q2 : Cycle mat where
  size := 3
  row := ⟨![4, 6, 7], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![8, 3, 9]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def cycles : Fin 3 → Cycle mat := ![q0, q1, q2]
private def p : Fin 8 → List (Support mat) := ![[e0_12], [e1_13, e7_13, e7_12], [e2_14, e6_14, e6_3, e7_3, e7_12], [e3_8, e6_8, e6_3, e7_3, e7_12], [e4_9, e7_9, e7_12], [e5_10, e4_10, e4_9, e7_9, e7_12], [e6_3, e7_3, e7_12], [e7_12]]
private def c : Fin 15 → List (Support mat) := ![[e0_0, e0_12], [e1_1, e1_13, e7_13, e7_12], [e2_2, e2_14, e6_14, e6_3, e7_3, e7_12], [e7_3, e7_12], [e3_4, e3_8, e6_8, e6_3, e7_3, e7_12], [e4_5, e4_9, e7_9, e7_12], [e5_6, e5_10, e4_10, e4_9, e7_9, e7_12], [e6_7, e6_3, e7_3, e7_12], [e6_8, e6_3, e7_3, e7_12], [e7_9, e7_12], [e4_10, e4_9, e7_9, e7_12], [e7_11, e7_12], [], [e7_13, e7_12], [e6_14, e6_3, e7_3, e7_12]]
private def split (t : Fin 8) (v : Fin 15) : List (Fin 3) :=
  if t == 4 && v == 8 then [2] else if t == 1 && v == 14 then [1] else if t == 1 && v == 10 then [0] else []

private theorem allPaths : Verified cycles p c split := by
  unfold Verified
  decide +kernel

theorem signed : Certified (binary form) a n := by
  refine ⟨?_, 3, cycles, spans cycles p c split allPaths, ?_⟩
  · decide +kernel
  · decide +kernel

end Levine.RankSeven.Sixteen.Sign5
