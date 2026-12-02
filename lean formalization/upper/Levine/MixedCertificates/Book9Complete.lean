import Levine.MixedCertificates.Book9
import Levine.MixedCertificates.Book9Routing

namespace Levine.Mixed

set_option maxRecDepth 131072
set_option maxHeartbeats 50000000

private theorem layouts_eq : BasisFilter.Book9Routing.layouts =
    Data.Book9.rows.map (fun row => row.1.on 9) := by rfl

/-- Every placement of the exceptional graph alongside this book has
insufficient total score for both charts to be high. -/
theorem Book9.all_prices : PriceAll 9 := by
  apply BasisFilter.Book9Routing.all_prices
  intro v h
  rw [layouts_eq] at h
  obtain ⟨row,mem,rfl⟩ := List.mem_map.mp h
  exact Data.Book9.fails mem

end Levine.Mixed
