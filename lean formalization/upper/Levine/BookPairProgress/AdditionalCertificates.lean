import Levine.RegularBookProgress
import Levine.BookPairPriceProgramSound
import Levine.BookPairPriceArithmetic.Part083
import Levine.BookPairPriceChecks.SelectedGroup045

/-! These diagrams have a checked budget for every choice of the physical
arrow endpoints. Each proof joins the finite endpoint classification with
its corresponding integer inequality. -/
namespace Levine.BookPair.Verified

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def additionalPrices : List (Fin 8371) := [8290,8291,8292,8293,8296,8297,8298,8300,8304,8305,8306,8308,8309,8311,8315,8318]

theorem additional_prices : AllPriced additionalPrices :=
  ⟨
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8290 (catalogue 8290) (by decide +kernel) PriceChecks.covered8290 PriceArithmetic.numeric8290,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8291 (catalogue 8291) (by decide +kernel) PriceChecks.covered8291 PriceArithmetic.numeric8291,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8292 (catalogue 8292) (by decide +kernel) PriceChecks.covered8292 PriceArithmetic.numeric8292,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8293 (catalogue 8293) (by decide +kernel) PriceChecks.covered8293 PriceArithmetic.numeric8293,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8296 (catalogue 8296) (by decide +kernel) PriceChecks.covered8296 PriceArithmetic.numeric8296,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8297 (catalogue 8297) (by decide +kernel) PriceChecks.covered8297 PriceArithmetic.numeric8297,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8298 (catalogue 8298) (by decide +kernel) PriceChecks.covered8298 PriceArithmetic.numeric8298,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8300 (catalogue 8300) (by decide +kernel) PriceChecks.covered8300 PriceArithmetic.numeric8300,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8304 (catalogue 8304) (by decide +kernel) PriceChecks.covered8304 PriceArithmetic.numeric8304,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8305 (catalogue 8305) (by decide +kernel) PriceChecks.covered8305 PriceArithmetic.numeric8305,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8306 (catalogue 8306) (by decide +kernel) PriceChecks.covered8306 PriceArithmetic.numeric8306,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8308 (catalogue 8308) (by decide +kernel) PriceChecks.covered8308 PriceArithmetic.numeric8308,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8309 (catalogue 8309) (by decide +kernel) PriceChecks.covered8309 PriceArithmetic.numeric8309,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8311 (catalogue 8311) (by decide +kernel) PriceChecks.covered8311 PriceArithmetic.numeric8311,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8315 (catalogue 8315) (by decide +kernel) PriceChecks.covered8315 PriceArithmetic.numeric8315,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8318 (catalogue 8318) (by decide +kernel) PriceChecks.covered8318 PriceArithmetic.numeric8318,
    True.intro⟩

/-- The surviving positive diagrams, in catalogue order. -/
def outstandingPrices : List (Fin 8371) := remainingRows.filter (fun j => j ∉ additionalPrices)

theorem outstanding_price_count : outstandingPrices.length=96 := by decide +kernel

theorem outstanding_prices_distinct : outstandingPrices.Nodup :=
  remaining_distinct.filter _

theorem catalogue_outside_outstanding_prices (j : Fin 8371) (h : j ∉ outstandingPrices) :
    (catalogue j).Low ∨ (catalogue j).Priced := by
  by_cases residual : j ∈ remainingRows
  · by_cases added : j ∈ additionalPrices
    · exact Or.inr (additional_prices.atIndex j added)
    · exact (h (List.mem_filter.mpr ⟨residual, decide_eq_true added⟩)).elim
  · exact catalogue_except j residual

end Levine.BookPair.Verified
