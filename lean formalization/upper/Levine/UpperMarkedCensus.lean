import Levine.UpperBookRemainder
import Levine.RankFourMarked
import Levine.RankThreeSingleTest
import Levine.MarkedCutTests

/-! The marked-edge estimates remove further representatives in dimensions
three and four. They bound every physical graph over those representatives
and permit arbitrary dependence of the scoring rule on the remaining hats. -/
namespace Levine.MarkedCensus

open SpaceCensus PhysicalChartRanks
open private priceTest from Levine.RankThreeSingleTest

def choice (r k : ℕ) : Bool :=
  if r = 3 then RankThreeMasks.choice k != 0 else if r = 4 then RankFourMarked.selected k else false

def marked (r k : ℕ) : Bool :=
  choice r k && (if r = 3 then priceTest k else RankFourMarked.test k)

def remaining (r k : ℕ) := CertifiedCensus.remaining r k && !marked r k

def Required : Prop := ∀ r, 3 ≤ r → r ≤ 7 → ∀ k : Fin (Archive.count r),
  remaining r k.val = true → Checked (Archive.basis r k.val)

theorem census (rest : Required) : CertifiedCensus.Required := by
  intro r lo hi k hr
  cases good : marked r k.val with
  | false => exact rest r lo hi k (by simp [remaining, hr, good])
  | true =>
    by_cases h3 : r = 3
    · subst r
      have pair : RankThreeMasks.choice k.val ≠ 0 ∧ priceTest k.val = true := by
        simpa [marked, choice] using good
      exact RankThreeMasks.checked_row k pair.1 MarkedCutTable.all_words pair.2
    by_cases h4 : r = 4
    · subst r
      have pair : RankFourMarked.selected k.val = true ∧ RankFourMarked.test k.val = true := by
        simpa [marked, choice] using good
      exact RankFourMarked.checked_of_test MarkedCutTable.all_words k pair.1 pair.2
    simp [marked, choice, h3, h4] at good

end Levine.MarkedCensus

namespace Levine

/-- The remaining finite graph classifications, book seatings, and book
prices suffice for every pair of almost-everywhere measurable rules. -/
theorem unrestrictedUpperBound_of_remaining_certificates
    (graphs : MarkedCensus.Required)
    (seats : ∀ j : Fin 155, j ∈ BookPair.Verified.remainingSeats →
      BookPair.Joint.run 0 148 j = true)
    (prices : ∀ j : Fin 8371, j ∈ BookPair.Verified.remainingRows →
      (BookPair.catalogue j).Low ∨ (BookPair.catalogue j).Priced) : UnrestrictedUpperBound :=
  unrestrictedUpperBound_of_remaining_graphs_seats_and_prices (MarkedCensus.census graphs) seats prices

theorem winProbability_le_of_remaining_certificates
    (graphs : MarkedCensus.Required)
    (seats : ∀ j : Fin 155, j ∈ BookPair.Verified.remainingSeats →
      BookPair.Joint.run 0 148 j = true)
    (prices : ∀ j : Fin 8371, j ∈ BookPair.Verified.remainingRows →
      (BookPair.catalogue j).Low ∨ (BookPair.catalogue j).Priced)
    (f g : Rule) (hf : Measurable f) (hg : Measurable g) : winProbability f g ≤ 7 / 20 :=
  unrestrictedUpperBound_of_remaining_certificates graphs seats prices f g hf.aemeasurable hg.aemeasurable

end Levine
