import Levine.BookPairPriceProgramSound
import Levine.BookPairPriceArithmetic.Row8325
import Levine.BookPairPriceChecks.Prefix084_00

/-! This book placement uses the adaptive search that selects a slot
after observing the earlier directed endpoints. -/
namespace Levine.BookPair

theorem priced8325 : (catalogue 8325).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8325 (catalogue 8325) (by decide +kernel)
    PriceChecks.covered8325 PriceArithmetic.numeric8325

end Levine.BookPair
