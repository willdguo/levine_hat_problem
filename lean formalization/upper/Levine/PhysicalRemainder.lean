import Levine.UpperMarkedCensus
import Levine.RankFourDoubleMarkedBounds
import Levine.RankFiveDoubleMarkedBounds

/-! In the two indicated mass ranges a physical cut space has at most two
independent defining equations. Their three nonzero linear combinations
determine the sum of a price over the intersection. Each accepted price
therefore covers every physical realization of the quotient representative. -/
namespace Levine.PhysicalRemainder

open SpaceCensus PhysicalChartRanks

def twoNormals (r k : ℕ) : Bool :=
  match r with
  | 4 => RankFourDoubleMarked.selected k && RankFourDoubleMarked.quickTest k
  | 5 => RankFiveDoubleMarked.selected k && RankFiveDoubleMarked.quickTest k
  | _ => false

def remaining (r k : ℕ) := MarkedCensus.remaining r k && !twoNormals r k

def Required : Prop := ∀ r, 3 ≤ r → r ≤ 7 → ∀ k : Fin (Archive.count r),
  remaining r k.val = true → Checked (Archive.basis r k.val)

theorem marked (rest : Required) : MarkedCensus.Required := by
  intro r lo hi k old
  by_cases pass : twoNormals r k.val = true
  · by_cases four : r = 4
    · subst r
      obtain ⟨used, ok⟩ := Bool.and_eq_true_iff.mp pass
      exact RankFourDoubleMarked.checked_of_quickTest k MarkedCutTable.all_words used ok
    by_cases five : r = 5
    · subst r
      obtain ⟨used, ok⟩ := Bool.and_eq_true_iff.mp pass
      exact RankFiveDoubleMarked.checked_of_quickTest k MarkedCutTable.all_words used ok
    simp [twoNormals] at pass
  · exact rest r lo hi k (by simp [remaining, old, pass])

/-- Each outstanding row already belongs to the marked-edge census. -/
theorem count_le (r : ℕ) :
    ((List.range (Archive.count r)).filter (remaining r)).length ≤
      ((List.range (Archive.count r)).filter (MarkedCensus.remaining r)).length := by
  have eq : (List.range (Archive.count r)).filter (remaining r) =
      ((List.range (Archive.count r)).filter (MarkedCensus.remaining r)).filter (!twoNormals r ·) := by
    simp only [List.filter_filter]
    apply List.filter_congr
    intro k _
    exact Bool.and_comm _ _
  rw [eq]
  exact List.length_filter_le ..

end Levine.PhysicalRemainder
