import Levine.RankSixSigned.Contact0
import Levine.RankSixSigned.Contact36
import Levine.RankSixSigned.Contact52
import Levine.RankSixSigned.Contact136
import Levine.RankSixSigned.HubList0
import Levine.RankSixSigned.HubList36
import Levine.RankSixSigned.HubList52
import Levine.RankSixSigned.HubList136
import Levine.RankSixSigned.HubPatterns

namespace Levine.RankSixSigned

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus PhysicalCutMasks

variable {n : ℕ} {i j : Point → Fin n} {f : Word n → Four →ₗ[Bit] Bit}

private theorem hub_case {d : ℕ} (selected : d ∈ [0, 36, 52, 136])
    (different : ∀ v, i v ≠ j v)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis 6 251))
    (rank : Module.finrank Bit (decode (Archive.basis 6 251)) = 6)
    (rep : Represents 6 251 (hubMask d) i j)
    (touch : ∀ u : Fin 15, touchesHub i j (numbered u))
    (paid : ℕ → Bool) (ready : HubRoutes.Covered d paid)
    (notPaid : ∀ a, AtHub i j a → paid a ≠ true)
    (high : GraphRelabel.High i j f) : VisibleCensus.Listed i j := by
  obtain ⟨a, ha, carried, star⟩ :=
    hub_patterns d selected different chart rank rep touch
  exact ready a ha (notPaid a star) carried f high

theorem four_masks {d : ℕ} (selected : d ∈ [0, 36, 52, 136])
    (different : ∀ v, i v ≠ j v)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis 6 251))
    (rank : Module.finrank Bit (decode (Archive.basis 6 251)) = 6)
    (rep : Represents 6 251 (hubMask d) i j)
    (high : GraphRelabel.High i j f) : VisibleCensus.Listed i j := by
  simp only [List.mem_cons, List.not_mem_nil, or_false] at selected
  rcases selected with rfl | rfl | rfl | rfl
  · exact hub_case (by decide) different chart rank rep
      (Colours.contact0 different rep chart rank high) HubRoutes.skip0 HubRoutes.ready0
      (fun a star => HubTotals.not_paid a rep chart rank high
        (Colours.contact0 different rep chart rank high) star HubRoutes.profiles HubRoutes.labels
        HubRoutes.left0 HubRoutes.right0 6144 HubRoutes.leftBound0 HubRoutes.rightBound0
        HubRoutes.size0) high
  · exact hub_case (by decide) different chart rank rep
      (Colours.contact36 different rep chart rank high) HubRoutes.skip36 HubRoutes.ready36
      (fun a star => HubTotals.not_paid a rep chart rank high
        (Colours.contact36 different rep chart rank high) star HubRoutes.profiles HubRoutes.labels
        HubRoutes.left36 HubRoutes.right36 3072 HubRoutes.leftBound36 HubRoutes.rightBound36
        HubRoutes.size36) high
  · exact hub_case (by decide) different chart rank rep
      (Colours.contact52 different rep chart rank high) HubRoutes.skip52 HubRoutes.ready52
      (fun a star => HubTotals.not_paid a rep chart rank high
        (Colours.contact52 different rep chart rank high) star HubRoutes.profiles HubRoutes.labels
        HubRoutes.left52 HubRoutes.right52 3072 HubRoutes.leftBound52 HubRoutes.rightBound52
        HubRoutes.size52) high
  · exact hub_case (by decide) different chart rank rep
      (Colours.contact136 different rep chart rank high) HubRoutes.skip136 HubRoutes.ready136
      (fun a star => HubTotals.not_paid a rep chart rank high
        (Colours.contact136 different rep chart rank high) star HubRoutes.profiles HubRoutes.labels
        HubRoutes.left136 HubRoutes.right136 3072 HubRoutes.leftBound136 HubRoutes.rightBound136
        HubRoutes.size136) high

end Levine.RankSixSigned
