import Levine.MixedCertificates.Book6
import Levine.MixedCertificates.Book6Routing

namespace Levine.Mixed

set_option maxRecDepth 131072
set_option maxHeartbeats 50000000

private theorem layouts_eq : BasisFilter.Book6Routing.layouts =
    Data.Book6.rows.map (fun row => row.1.on 6) := by rfl

/-- Every placement of the exceptional graph alongside this book has
insufficient total score for both charts to be high. -/
theorem Book6.all_prices : PriceAll 6 := by
  apply BasisFilter.Book6Routing.all_prices
  intro v h
  rw [layouts_eq] at h
  obtain ⟨row,mem,rfl⟩ := List.mem_map.mp h
  exact Data.Book6.fails mem

end Levine.Mixed
