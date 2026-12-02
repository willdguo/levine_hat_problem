import Levine.MixedCertificates.Book8
import Levine.MixedCertificates.Book8Routing

namespace Levine.Mixed

set_option maxRecDepth 131072
set_option maxHeartbeats 50000000

private theorem layouts_eq : BasisFilter.Book8Routing.layouts =
    Data.Book8.rows.map (fun row => row.1.on 8) := by rfl

/-- Every placement of the exceptional graph alongside this book has
insufficient total score for both charts to be high. -/
theorem Book8.all_prices : PriceAll 8 := by
  apply BasisFilter.Book8Routing.all_prices
  intro v h
  rw [layouts_eq] at h
  obtain ⟨row,mem,rfl⟩ := List.mem_map.mp h
  exact Data.Book8.fails mem

end Levine.Mixed
