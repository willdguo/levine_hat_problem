import Levine.UpperMarkedCensus
import Levine.RankFourDoubleMarkedBounds
import Levine.RankFiveDoubleMarkedBounds
import Levine.MiddleRankVerified
import Levine.RankThreeVerified
import Levine.RankSevenZero.Checked
import Levine.RankSevenTwo.Checked
import Levine.RankSevenFour.Checked
import Levine.RankSevenThirteen.Checked
import Levine.RankSevenFifteen.Checked
import Levine.RankSevenSixteen.Checked

/-! Rows proved with a uniform bound on the cut space are removed
before asking for a classification of the other physical graphs. -/
namespace Levine.PhysicalRemainder

open SpaceCensus PhysicalChartRanks

def twoNormals (r k : ℕ) : Bool :=
  match r with
  | 4 => RankFourDoubleMarked.selected k && RankFourDoubleMarked.quickTest k
  | 5 => RankFiveDoubleMarked.selected k && RankFiveDoubleMarked.quickTest k
  | _ => false

open MiddleRankIndex (Verified)

/-- The six cases left by the tetrahedral and earlier price checks. -/
def seven : Verified 7 := Verified.ofList [
  Verified.single RankSeven.Zero.checked,
  Verified.single RankSeven.Two.checked,
  Verified.single RankSeven.Fourth.checked,
  Verified.single RankSeven.Thirteen.checked,
  Verified.single RankSeven.Fifteen.checked,
  Verified.single RankSeven.Sixteen.checked]

set_option maxRecDepth 65536 in
set_option maxHeartbeats 0 in
private theorem covers_seven : ∀ k : Fin (Archive.count 7),
    (CertifiedCensus.seven k.val || seven.bits.testBit k.val) = true := by
  decide +kernel

/-- Every one of the 37 rank-seven representatives is covered. The
statement allows any number of hats, including hats outside the graph. -/
theorem seven_complete (k : Fin (Archive.count 7)) : Checked (Archive.basis 7 k.val) := by
  rcases Bool.or_eq_true_iff.mp (covers_seven k) with old | extra
  · obtain ⟨a, ha, eq⟩ := List.any_eq_true.mp old
    exact RankSeven.PhysicalRows.checked k ((Fin.ext (beq_iff_eq.mp eq) : a = k) ▸ ha)
  · exact seven.sound k extra

def discharged (r k : ℕ) : Bool :=
  if r = 7 then true
  else if r = 3 then RankThreeVerified.index.bits.testBit k
  else MiddleRankIndex.selected r k || twoNormals r k

def remaining (r k : ℕ) := MarkedCensus.remaining r k && !discharged r k

def Required : Prop := ∀ r, 3 ≤ r → r ≤ 6 → ∀ k : Fin (Archive.count r),
  remaining r k.val = true → Checked (Archive.basis r k.val)

theorem marked (rest : Required) : MarkedCensus.Required := by
  intro r lo hi k old
  by_cases high : r = 7
  · subst r
    exact seven_complete k
  by_cases pass : discharged r k.val = true
  · rw [discharged, if_neg high] at pass
    by_cases three : r = 3
    · subst r
      exact RankThreeVerified.index.sound k pass
    rw [if_neg three] at pass
    rcases Bool.or_eq_true_iff.mp pass with indexed | pass
    · exact MiddleRankIndex.checked_of_selected k indexed
    by_cases four : r = 4
    · subst r
      obtain ⟨used, ok⟩ := Bool.and_eq_true_iff.mp pass
      exact RankFourDoubleMarked.checked_of_quickTest k MarkedCutTable.all_words used ok
    by_cases five : r = 5
    · subst r
      obtain ⟨used, ok⟩ := Bool.and_eq_true_iff.mp pass
      exact RankFiveDoubleMarked.checked_of_quickTest k MarkedCutTable.all_words used ok
    simp [twoNormals] at pass
  · exact rest r lo (by omega) k (by simp [remaining, old, pass])

/-- Each outstanding row already belongs to the marked-edge census. -/
theorem count_le (r : ℕ) :
    ((List.range (Archive.count r)).filter (remaining r)).length ≤
      ((List.range (Archive.count r)).filter (MarkedCensus.remaining r)).length := by
  have eq : (List.range (Archive.count r)).filter (remaining r) =
      ((List.range (Archive.count r)).filter (MarkedCensus.remaining r)).filter (!discharged r ·) := by
    simp only [List.filter_filter]
    apply List.filter_congr
    intro k _
    exact Bool.and_comm _ _
  rw [eq]
  exact List.length_filter_le ..

end Levine.PhysicalRemainder
