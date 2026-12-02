import Levine.BookPairPriceProgramSound
import Levine.BookPairPriceArithmetic.Row3385
import Levine.BookPairPriceChecks.Single058_00

/-! A complete positive ledger, including its endpoint search and all
728 independent upper bounds for the selected prices. -/
namespace Levine.BookPair
theorem priced3385 : (catalogue 3385).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3385 (catalogue 3385) (by decide +kernel)
    PriceChecks.covered3385 PriceArithmetic.numeric3385
end Levine.BookPair
