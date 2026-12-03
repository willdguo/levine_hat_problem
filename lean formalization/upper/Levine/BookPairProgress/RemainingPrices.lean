import Levine.BookPriceTransfers

/-! The remaining regular-book prices are a concrete list. Each removed
diagram either has a physical price certificate or inherits one through a
checked relabeling of its input hats. -/
namespace Levine.BookPair.Verified
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private def equivalentRows : List (Fin 8371) := [8281,8283,8284,8285]

private theorem equivalentPaid : AllPriced equivalentRows :=
  ⟨Transferred.priced8281, Transferred.priced8283, Transferred.priced8284, Transferred.priced8285, True.intro⟩

private def further := equivalentRows
private theorem further_paid : AllPriced further :=
  equivalentPaid

/-- Exactly these catalogue entries still need a numerical price proof. -/
def unpricedDiagrams : List (Fin 8371) := outstandingPrices.filter (fun j => j ∉ further)

theorem unpriced_diagram_count : unpricedDiagrams.length = 92 := by decide +kernel

theorem unpriced_diagrams_distinct : unpricedDiagrams.Nodup :=
  outstanding_prices_distinct.filter _

/-- The price bank covers every normalized diagram outside the list. -/
theorem priced_or_low_outside (j : Fin 8371) (h : j ∉ unpricedDiagrams) :
    (catalogue j).Low ∨ (catalogue j).Priced := by
  by_cases residual : j ∈ outstandingPrices
  · by_cases proved : j ∈ further
    · exact Or.inr (further_paid.atIndex j proved)
    · exact (h (List.mem_filter.mpr ⟨residual, decide_eq_true proved⟩)).elim
  · exact catalogue_outside_outstanding_prices j residual

end Levine.BookPair.Verified
