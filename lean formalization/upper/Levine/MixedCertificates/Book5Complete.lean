import Levine.MixedCertificates.Book5
import Levine.MixedCertificates.Book5Routing

namespace Levine.Mixed

set_option maxRecDepth 131072
set_option maxHeartbeats 50000000

private theorem layouts_eq : BasisFilter.Book5Routing.layouts =
    Data.Book5.rows.map (fun row => row.1.on 5) := by rfl

/-- Every placement of the exceptional graph alongside this book has
insufficient total score for both charts to be high. -/
theorem Book5.all_prices : PriceAll 5 := by
  apply BasisFilter.Book5Routing.all_prices
  intro v h
  rw [layouts_eq] at h
  obtain ⟨row,mem,rfl⟩ := List.mem_map.mp h
  exact Data.Book5.fails mem

end Levine.Mixed
