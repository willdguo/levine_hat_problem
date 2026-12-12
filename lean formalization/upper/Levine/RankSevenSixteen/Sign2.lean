import Levine.GradientSigning
import Levine.RankSevenSixteen.Orbits

namespace Levine.RankSeven.Sixteen.Sign2

open Anchor CutSpace QuotientBridge GradientSigning GraphicGradient
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

def form : PhysicalBasis.Form 9 := (forms 2).form
def a := GradientSigning.columns ![1, 2, 4, 320, 8, 16, 32, 64, 73, 272, 128, 256, 257, 258, 229]
def n := GradientSigning.columns ![0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1]
private def mat := binary form

private def e0_12 : Support mat := link mat 0 12 (by decide +kernel)
private def e8_12 : Support mat := link mat 8 12 (by decide +kernel)
private def e8_9 : Support mat := link mat 8 9 (by decide +kernel)
private def e4_9 : Support mat := link mat 4 9 (by decide +kernel)
private def e4_5 : Support mat := link mat 4 5 (by decide +kernel)
private def e1_13 : Support mat := link mat 1 13 (by decide +kernel)
private def e8_13 : Support mat := link mat 8 13 (by decide +kernel)
private def e2_14 : Support mat := link mat 2 14 (by decide +kernel)
private def e6_14 : Support mat := link mat 6 14 (by decide +kernel)
private def e6_3 : Support mat := link mat 6 3 (by decide +kernel)
private def e8_3 : Support mat := link mat 8 3 (by decide +kernel)
private def e3_8 : Support mat := link mat 3 8 (by decide +kernel)
private def e6_8 : Support mat := link mat 6 8 (by decide +kernel)
private def e5_14 : Support mat := link mat 5 14 (by decide +kernel)
private def e7_14 : Support mat := link mat 7 14 (by decide +kernel)
private def e0_0 : Support mat := link mat 0 0 (by decide +kernel)
private def e1_1 : Support mat := link mat 1 1 (by decide +kernel)
private def e2_2 : Support mat := link mat 2 2 (by decide +kernel)
private def e3_4 : Support mat := link mat 3 4 (by decide +kernel)
private def e5_6 : Support mat := link mat 5 6 (by decide +kernel)
private def e6_7 : Support mat := link mat 6 7 (by decide +kernel)
private def e7_10 : Support mat := link mat 7 10 (by decide +kernel)
private def e8_11 : Support mat := link mat 8 11 (by decide +kernel)
private def q0 : Cycle mat where
  size := 3
  row := ⟨![0, 6, 8], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![8, 3, 12]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def q1 : Cycle mat where
  size := 3
  row := ⟨![0, 6, 8], by unfold Function.Injective; decide +kernel⟩
  col := numbered ∘ ![14, 3, 12]
  next := finRotate _
  distinct := by decide +kernel
  cells := by decide +kernel

private def cycles : Fin 2 → Cycle mat := ![q0, q1]
private def p : Fin 9 → List (Support mat) := ![[e0_12, e8_12, e8_9, e4_9, e4_5], [e1_13, e8_13, e8_9, e4_9, e4_5], [e2_14, e6_14, e6_3, e8_3, e8_9, e4_9, e4_5], [e3_8, e6_8, e6_3, e8_3, e8_9, e4_9, e4_5], [e4_5], [e5_14, e6_14, e6_3, e8_3, e8_9, e4_9, e4_5], [e6_3, e8_3, e8_9, e4_9, e4_5], [e7_14, e6_14, e6_3, e8_3, e8_9, e4_9, e4_5], [e8_9, e4_9, e4_5]]
private def c : Fin 15 → List (Support mat) := ![[e0_0, e0_12, e8_12, e8_9, e4_9, e4_5], [e1_1, e1_13, e8_13, e8_9, e4_9, e4_5], [e2_2, e2_14, e6_14, e6_3, e8_3, e8_9, e4_9, e4_5], [e8_3, e8_9, e4_9, e4_5], [e3_4, e3_8, e6_8, e6_3, e8_3, e8_9, e4_9, e4_5], [], [e5_6, e5_14, e6_14, e6_3, e8_3, e8_9, e4_9, e4_5], [e6_7, e6_3, e8_3, e8_9, e4_9, e4_5], [e6_8, e6_3, e8_3, e8_9, e4_9, e4_5], [e4_9, e4_5], [e7_10, e7_14, e6_14, e6_3, e8_3, e8_9, e4_9, e4_5], [e8_11, e8_9, e4_9, e4_5], [e8_12, e8_9, e4_9, e4_5], [e8_13, e8_9, e4_9, e4_5], [e6_14, e6_3, e8_3, e8_9, e4_9, e4_5]]
private def split (t : Fin 9) (v : Fin 15) : List (Fin 2) :=
  if t == 0 && v == 14 then [1] else if t == 0 && v == 8 then [0] else []

private theorem allPaths : Verified cycles p c split := by
  unfold Verified
  decide +kernel

theorem signed : Certified (binary form) a n := by
  refine ⟨?_, 2, cycles, spans cycles p c split allPaths, ?_⟩
  · decide +kernel
  · decide +kernel

end Levine.RankSeven.Sixteen.Sign2
