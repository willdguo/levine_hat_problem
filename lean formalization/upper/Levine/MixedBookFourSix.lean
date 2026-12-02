import Levine.MixedBookFour
import Levine.MixedCertificates.Book6Complete

namespace Levine.Mixed

/-- These four book types remain after pricing every placement of
books four and six against the exceptional seven-hat graph. -/
def remainingBookTypes : List (Fin 10) := [5,7,8,9]

theorem mixedSevenExclusion_of_four_books
    (books : ∀ k∈remainingBookTypes, PriceAll k) : Classification.MixedSevenExclusion := by
  apply mixedSevenExclusion_of_five_books
  intro k hk
  have cases : ∀ s : Fin 10, 5≤s.val → s=6 ∨ s∈remainingBookTypes := by decide
  rcases cases k hk with rfl|mem
  · exact Book6.all_prices
  · exact books k mem

theorem four_book_normal_count :
    (CoreGeometry.possible.filter (fun p => remainingBookTypes.contains p.1)).length=76 := by decide +kernel

end Levine.Mixed
