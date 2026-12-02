import Levine.MixedFamilies
import Levine.MixedCertificates.Book4Complete

/-! The first book contributes 1,872 placements among the mixed
seven-hat comparisons. Its prices and its geometric enumeration
have both been checked. -/

namespace Levine.Mixed

theorem mixedSevenExclusion_of_five_books
    (books : ∀ k : Fin 10, 5≤k.val → PriceAll k) : Classification.MixedSevenExclusion := by
  apply mixedSevenExclusion_of_books
  intro k hk
  by_cases eq : k=4
  · simpa only [eq] using Book4.all_prices
  · apply books
    have ne : k.val≠4 := fun h => eq (Fin.ext h)
    omega

theorem other_book_normal_count :
    (CoreGeometry.possible.filter (fun p => decide (5≤p.1.val))).length=92 := by decide +kernel

end Levine.Mixed
