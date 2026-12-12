import Levine.GradientSigning
import Levine.RankSevenSixteen.Orbits

namespace Levine.RankSeven.Sixteen.Sign6

open Anchor CutSpace QuotientBridge GradientSigning GraphicGradient
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

def form : PhysicalBasis.Form 8 := (forms 6).form
def a := GradientSigning.columns ![1, 192, 2, 4, 131, 96, 8, 68, 16, 32, 41, 64, 65, 128, 176]
def n := GradientSigning.columns ![0, 128, 0, 0, 0, 32, 0, 0, 0, 0, 0, 0, 0, 0, 32]
private def mat := binary form

private def e0_12 : Support mat := link mat 0 12 (by decide +kernel)
private def e1_4 : Support mat := link mat 1 4 (by decide +kernel)
private def e0_4 : Support mat := link mat 0 4 (by decide +kernel)
private def e2_7 : Support mat := link mat 2 7 (by decide +kernel)
private def e6_7 : Support mat := link mat 6 7 (by decide +kernel)
private def e6_12 : Support mat := link mat 6 12 (by decide +kernel)
private def e3_10 : Support mat := link mat 3 10 (by decide +kernel)
private def e0_10 : Support mat := link mat 0 10 (by decide +kernel)
private def e4_14 : Support mat := link mat 4 14 (by decide +kernel)
private def e7_14 : Support mat := link mat 7 14 (by decide +kernel)
private def e7_4 : Support mat := link mat 7 4 (by decide +kernel)
private def e5_10 : Support mat := link mat 5 10 (by decide +kernel)
private def e0_0 : Support mat := link mat 0 0 (by decide +kernel)
private def e6_1 : Support mat := link mat 6 1 (by decide +kernel)
private def e1_2 : Support mat := link mat 1 2 (by decide +kernel)
private def e2_3 : Support mat := link mat 2 3 (by decide +kernel)
private def e6_5 : Support mat := link mat 6 5 (by decide +kernel)
private def e3_6 : Support mat := link mat 3 6 (by decide +kernel)
private def e4_8 : Support mat := link mat 4 8 (by decide +kernel)
private def e5_9 : Support mat := link mat 5 9 (by decide +kernel)
private def e6_11 : Support mat := link mat 6 11 (by decide +kernel)
private def e7_13 : Support mat := link mat 7 13 (by decide +kernel)
private def q0 : Cycle mat where
  size := 3
  row := ⟨![5, 6, 0], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![5, 12, 10]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def q1 : Cycle mat where
  size := 3
  row := ⟨![5, 7, 0], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![14, 4, 10]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def q2 : Cycle mat where
  size := 3
  row := ⟨![7, 6, 0], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![1, 12, 4]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def cycles : Fin 3 → Cycle mat := ![q0, q1, q2]
private def p : Fin 8 → List (Support mat) := ![[e0_12], [e1_4, e0_4, e0_12], [e2_7, e6_7, e6_12], [e3_10, e0_10, e0_12], [e4_14, e7_14, e7_4, e0_4, e0_12], [e5_10, e0_10, e0_12], [e6_12], [e7_4, e0_4, e0_12]]
private def c : Fin 15 → List (Support mat) := ![[e0_0, e0_12], [e6_1, e6_12], [e1_2, e1_4, e0_4, e0_12], [e2_3, e2_7, e6_7, e6_12], [e0_4, e0_12], [e6_5, e6_12], [e3_6, e3_10, e0_10, e0_12], [e6_7, e6_12], [e4_8, e4_14, e7_14, e7_4, e0_4, e0_12], [e5_9, e5_10, e0_10, e0_12], [e0_10, e0_12], [e6_11, e6_12], [], [e7_13, e7_4, e0_4, e0_12], [e7_14, e7_4, e0_4, e0_12]]
private def split (t : Fin 8) (v : Fin 15) : List (Fin 3) :=
  if t == 7 && v == 1 then [2] else if t == 5 && v == 14 then [1] else if t == 5 && v == 5 then [0] else []

private theorem allPaths : Verified cycles p c split := by
  unfold Verified
  decide +kernel

theorem signed : Certified (binary form) a n := by
  refine ⟨?_, 3, cycles, spans cycles p c split allPaths, ?_⟩
  · decide +kernel
  · decide +kernel

end Levine.RankSeven.Sixteen.Sign6
