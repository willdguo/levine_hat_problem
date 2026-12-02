import Levine.MixedAfterEight
import Levine.MixedCertificates.Book9Complete

namespace Levine.Mixed

theorem mixedSevenExclusion_of_book_five (price : PriceAll 5) : Classification.MixedSevenExclusion := by
  apply mixedSevenExclusion_of_two_books
  intro k hk
  rcases (by decide : ∀ k∈afterEight,k=5 ∨ k=9) k hk with rfl|rfl
  · exact price
  · exact Book9.all_prices

end Levine.Mixed
