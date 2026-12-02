import Levine.MixedCertificates.Book4
import Levine.MixedCertificates.Book4Routing

namespace Levine.Mixed

set_option maxRecDepth 131072
set_option maxHeartbeats 50000000

private theorem layouts_eq : BasisFilter.Book4Routing.layouts =
    Data.Book4.rows.map (fun row => row.1.on 4) := by rfl

/-- Every placement of the exceptional graph alongside this book has
insufficient total score for both charts to be high. -/
theorem Book4.all_prices : PriceAll 4 := by
  apply BasisFilter.Book4Routing.all_prices
  intro v h
  rw [layouts_eq] at h
  obtain ⟨row,mem,rfl⟩ := List.mem_map.mp h
  exact Data.Book4.fails mem

end Levine.Mixed
