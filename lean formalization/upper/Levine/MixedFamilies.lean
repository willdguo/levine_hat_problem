import Levine.MixedCertificates.Frames1
import Levine.MixedCertificates.Frames2
import Levine.MixedCertificates.Frames3

/-! The three five-hat records are exhausted at every physical
placement opposite the exceptional seven-hat graph. This leaves
only the six book records in the mixed-family test. -/

namespace Levine.Mixed

private theorem no_zero_case : PriceAll 0 := by
  have none : ∀ k l, (0,k,l)∉CoreGeometry.possible := by decide +kernel
  intro k l h
  exact (none k l h).elim

theorem mixedSevenExclusion_of_books
    (books : ∀ k : Fin 10, 4≤k.val → PriceAll k) : Classification.MixedSevenExclusion := by
  apply mixedSevenExclusion_of_prices
  intro k
  fin_cases k
  · exact no_zero_case
  · exact Five.Core1.all_prices
  · exact Five.Core2.all_prices
  · exact Five.Core3.all_prices
  all_goals exact books _ (by decide)

theorem book_normal_count :
    (CoreGeometry.possible.filter (fun p => decide (4≤p.1.val))).length=116 := by decide +kernel

end Levine.Mixed
