import Levine.MixedCertificates.Book7
import Levine.MixedCertificates.Book7Routing

namespace Levine.Mixed

set_option maxRecDepth 131072
set_option maxHeartbeats 50000000

private theorem layouts_eq : BasisFilter.Book7Routing.layouts =
    Data.Book7.rows.map (fun row => row.1.on 7) := by rfl

/-- Every placement of the exceptional graph alongside this book has
insufficient total score for both charts to be high. -/
theorem Book7.all_prices : PriceAll 7 := by
  apply BasisFilter.Book7Routing.all_prices
  intro v h
  rw [layouts_eq] at h
  obtain ⟨row,mem,rfl⟩ := List.mem_map.mp h
  exact Data.Book7.fails mem

end Levine.Mixed
