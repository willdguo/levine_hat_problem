import Levine.MixedAfterSeven
import Levine.MixedCertificates.Book8Complete

namespace Levine.Mixed

def afterEight : List (Fin 10) := [5,9]

theorem mixedSevenExclusion_of_two_books (books : ∀ k∈afterEight,PriceAll k) :
    Classification.MixedSevenExclusion := by
  apply mixedSevenExclusion_of_three_books
  intro k hk
  rcases (by decide : ∀ k∈afterSeven,k=8 ∨ k∈afterEight) k hk with rfl|h
  · exact Book8.all_prices
  · exact books k h

theorem two_book_normal_count :
    (CoreGeometry.possible.filter (fun p => afterEight.contains p.1)).length=44 := by decide +kernel

end Levine.Mixed
