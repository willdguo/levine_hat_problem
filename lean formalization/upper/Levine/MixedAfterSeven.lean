import Levine.MixedBookFourSix
import Levine.MixedCertificates.Book7Complete

namespace Levine.Mixed

def afterSeven : List (Fin 10) := [5,8,9]

theorem mixedSevenExclusion_of_three_books (books : ∀ k∈afterSeven,PriceAll k) :
    Classification.MixedSevenExclusion := by
  apply mixedSevenExclusion_of_four_books
  intro k hk
  rcases (by decide : ∀ k∈remainingBookTypes,k=7 ∨ k∈afterSeven) k hk with rfl|h
  · exact Book7.all_prices
  · exact books k h

theorem three_book_normal_count :
    (CoreGeometry.possible.filter (fun p => afterSeven.contains p.1)).length=60 := by decide +kernel

end Levine.Mixed
